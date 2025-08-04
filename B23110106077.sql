DROP TABLE IF EXISTS books;
CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
	title VARCHAR(255),
	author VARCHAR(255),
	year_published INT,
	isAvailable BOOLEAN,
	price NUMERIC(10,2),
	publication VARCHAR(255)
);
INSERT INTO books (title, author, year_published, isAvailable, price, publication)
VALUES 
('Sapiens', 'Yuval Noah Harari', 2011, TRUE, 18.50, 'Harvill Secker'),
('The Silent Patient', 'Alex Michaelides', 2019, TRUE, 14.00, 'Celadon Books'),
('Atomic Habits', 'James Clear', 2018, TRUE, 16.99, 'Avery'),
('Wonder', 'R.J. Palacio', 2012, TRUE, 11.99, 'Knopf Books for Young Readers'),
('Educated', 'Tara Westover', 2018, TRUE, 15.75, 'Random House'),
('The Midnight Library', 'Matt Haig', 2020, TRUE, 12.99, 'Canongate Books'),
('It Ends with Us', 'Colleen Hoover', 2016, TRUE, 10.99, 'Atria Books'),
('The Seven Husbands of Evelyn Hugo', 'Taylor Jenkins Reid', 2017, TRUE, 11.95, 'Atria Books'),
('Verity', 'Colleen Hoover', 2018, FALSE, 13.99, 'Grand Central Publishing'),
('Think and Grow Rich', 'Napoleon Hill', 1937, TRUE, 9.99, 'The Ralston Society'),
('Rich Dad Poor Dad', 'Robert T. Kiyosaki', 1997, TRUE, 14.25, 'Warner Books'),
('The Power of Now', 'Eckhart Tolle', 1997, TRUE, 13.50, 'New World Library'),
('The 5 AM Club', 'Robin Sharma', 2018, FALSE, 12.99, 'HarperCollins'),
('The Four Agreements', 'Don Miguel Ruiz', 1997, TRUE, 8.75, 'Amber-Allen Publishing'),
('Man’s Search for Meaning', 'Viktor E. Frankl', 1946, TRUE, 11.25, 'Beacon Press');
SELECT * FROM books 
WHERE year_published > 2000;
SELECT * FROM books 
WHERE price < 599.00
ORDER BY price DESC;
SELECT * FROM books 
ORDER BY price DESC 
LIMIT 3;
SELECT * FROM books 
ORDER BY year_published DESC
OFFSET 2
LIMIT 2;
SELECT * FROM books 
WHERE publication = 'XYZ'
ORDER BY title ASC;