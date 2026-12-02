from dataclasses import dataclass, field
from datetime import datetime
from enum import Enum


class StatutCommande(Enum):
    EN_ATTENTE = "EN_ATTENTE"
    PAYEE = "PAYEE"
    EXPEDIEE = "EXPEDIEE"
    LIVREE = "LIVREE"
    ANNULEE = "ANNULEE"


@dataclass
class Produit:
    reference: str
    libelle: str
    prix: float
    stock: int = 0

    def est_en_stock(self) -> bool:
        return self.stock > 0

    def decrementer_stock(self, q: int) -> None:
        if q > self.stock:
            raise ValueError("Stock insuffisant")
        self.stock -= q


@dataclass
class LigneCommande:
    produit: Produit
    quantite: int
    prix_unitaire: float

    def sous_total(self) -> float:
        return self.quantite * self.prix_unitaire


@dataclass
class Commande:
    numero: str
    date_commande: datetime = field(default_factory=datetime.now)
    statut: StatutCommande = StatutCommande.EN_ATTENTE
    lignes: list[LigneCommande] = field(default_factory=list)

    def total(self) -> float:
        return sum(l.sous_total() for l in self.lignes)

    def valider(self) -> None:
        self.statut = StatutCommande.PAYEE