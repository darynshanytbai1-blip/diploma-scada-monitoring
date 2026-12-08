"""Observer үлгісі: дабыл туралы бірнеше алушыға хабарлау (класс қаңқасы)."""
from abc import ABC, abstractmethod
from dataclasses import dataclass


@dataclass
class Parameter:
    name: str
    min_value: float
    max_value: float

    def check_limit(self, value: float) -> bool:
        return value < self.min_value or value > self.max_value


@dataclass
class Alarm:
    parameter_name: str
    value: float
    severity: str


class AlarmObserver(ABC):
    @abstractmethod
    def update(self, alarm: Alarm) -> None: ...


class AlarmSubject:
    def __init__(self) -> None:
        self._observers: list[AlarmObserver] = []

    def attach(self, observer: AlarmObserver) -> None:
        self._observers.append(observer)

    def detach(self, observer: AlarmObserver) -> None:
        self._observers.remove(observer)

    def check(self, parameter: Parameter, value: float) -> None:
        if not parameter.check_limit(value):
            return
        alarm = Alarm(parameter.name, value, "Жоғары")
        for observer in self._observers:
            observer.update(alarm)


class DashboardNotifier(AlarmObserver):
    def update(self, alarm: Alarm) -> None:
        print(f"[Экран] {alarm.parameter_name}: {alarm.value}")


class EmailNotifier(AlarmObserver):
    def update(self, alarm: Alarm) -> None:
        print(f"[Email] {alarm.severity}: {alarm.parameter_name}")


class AuditLogger(AlarmObserver):
    def update(self, alarm: Alarm) -> None:
        print(f"[Журнал] {alarm}")


if __name__ == "__main__":
    subject = AlarmSubject()
    for o in (DashboardNotifier(), EmailNotifier(), AuditLogger()):
        subject.attach(o)
    subject.check(Parameter("Н-101 қысымы", 5, 16), 18.4)
