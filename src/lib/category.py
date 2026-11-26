import dataclasses
import typing

from .meta import Meta

@dataclasses.dataclass(frozen=True)
class Category:

    id: int
    name: str
    par: int
    chds: list['Category'] = dataclasses.field(default_factory=list)
    posts: list[Meta] = dataclasses.field(default_factory=list)

    all: typing.ClassVar[list['Category']] = []

    @property
    def pars(self) -> list['Category']:

        cats: list['Category'] = [self]

        while cats[-1].par != -1:
            cats.append(Category.all[cats[-1].par])

        cats.reverse()

        return cats
