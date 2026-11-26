import dataclasses
import datetime
import pathlib
import tomllib
import typing

@dataclasses.dataclass(frozen=True)
class Meta:

    title: str
    id: str
    category: int
    date: datetime.date
    order: int
    favorite: bool

    all: typing.ClassVar[dict[str, 'Meta']] = {}

    @classmethod
    def load(cls, pth: pathlib.Path) -> 'Meta':

        with pth.open('rb') as f:
            meta = cls(**tomllib.load(f))

        cls.all[meta.id] = meta

        return meta
