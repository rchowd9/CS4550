-- CREATE the child TABLE (product) WITH FOREIGN KEY CONSTRAINT
CREATE TABLE product(
    pname VARCHAR(10),                -- Product name
    price DECIMAL(10,2),              -- Product price
    category VARCHAR(10),             -- Product category
    manufacturer VARCHAR(10),         -- Manufacturer (REFERENCES company)
    PRIMARY KEY (pname, manufacturer), -- Composite PRIMARY KEY
    FOREIGN KEY (manufacturer) REFERENCES company(cname)  -- FOREIGN KEY CONSTRAINT
);

-- INSERT product data
INSERT INTO product VALUES('Pikachu', 19.99, 'Toy', 'ToyWorks');
INSERT INTO product VALUES('Pikachu', 19.99, 'Toy', 'ToyFriends');
INSERT INTO product VALUES('Pokeball', 29.99, 'Electronic', 'ToyCo');
INSERT INTO product VALUES('Bulbasaur', 149.99, 'Toy', 'ToyFriends');
INSERT INTO product VALUES('Charizard', 203.99, 'Toy', 'ToyCo');
INSERT INTO product VALUES('PokeCamera', 19.99, 'Electronic', 'ToyWorks');
