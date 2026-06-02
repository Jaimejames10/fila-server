import datetime

def show_current_year() -> str:
    """
    Esta funcion utilitaria retorna el año actual
    """
    return str(datetime.datetime.now().year)
    