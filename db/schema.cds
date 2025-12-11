namespace qmacro;

type Status : String enum {
  Up;
  Down;
}

type OrderStatus : String enum {
  New;
  Approved;
  Rejected;
}

entity Switches {
  key ID    : Integer;
      status: Status default #Down;
}

entity Orders {
  key ID          : Integer;
      description : String;
      status      : OrderStatus default #New;
}
