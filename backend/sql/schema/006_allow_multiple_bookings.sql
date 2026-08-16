-- +goose Up
ALTER TABLE groups
DROP CONSTRAINT groups_email_key;

ALTER TABLE groups
ADD CONSTRAINT groups_email_tour_date_key
UNIQUE (email, requested_tour_id, requested_date);


-- +goose Down
ALTER TABLE groups
DROP CONSTRAINT groups_email_tour_date_key;

ALTER TABLE groups
ADD CONSTRAINT groups_email_key
UNIQUE (email);
