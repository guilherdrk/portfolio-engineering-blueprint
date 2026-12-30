-- Experimento 1
START TRANSACTION;

UPDATE contact_messages
SET status = 'READ'
WHERE id = 1;

INSERT INTO message_status_history (message_id, old_status, new_status, changed_by, note)
VALUES (1, 'NEW', 'READ', 'guilherme', 'Mensagem lida no painel admin');

COMMIT;

SELECT id, sender_name, status
FROM contact_messages
WHERE id = 1;

SELECT id, message_id, old_status, new_status, changed_by, note, changed_at
FROM message_status_history;


-- Experimento 2
START TRANSACTION;

UPDATE contact_messages
SET status = 'REPLIED'
WHERE id = 1;

INSERT INTO message_status_history (message_id, old_status, new_status, changed_by, note)
VALUES (1, 'READ', 'REPLIED', 'guilherme', 'Simulando erro antes de confirmar');

SELECT id, status
FROM contact_messages
WHERE id = 1;

ROLLBACK;

SELECT id, status
FROM contact_messages
WHERE id = 1;

SELECT id, message_id, old_status, new_status
FROM message_status_history;