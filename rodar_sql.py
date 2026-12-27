"""python rodar_sql.py  roda reconciliacao.sql em um SQLite temporário e mostra o resultado."""
import pathlib, sqlite3, sys


def rodar():
    partes = (pathlib.Path(__file__).parent / "reconciliacao.sql").read_text(encoding="utf-8").split("-- @consulta ")
    db = sqlite3.connect(":memory:")
    db.executescript(partes[0])
    for parte in partes[1:]:
        titulo, sql = parte.split("\n", 1)
        c = db.execute(sql.split(";")[0])
        yield titulo, [d[0] for d in c.description], c.fetchall()
    db.close()


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    for titulo, colunas, linhas in rodar():
        tabela = [colunas] + [["" if v is None else str(v) for v in l] for l in linhas]
        larguras = [max(len(l[i]) for l in tabela) for i in range(len(colunas))]
        print(f"\n{titulo}\n")
        for l in tabela:
            print("  ".join(v.ljust(w) for v, w in zip(l, larguras)).rstrip())
