DROP TABLE IF EXISTS analytics_events;

CREATE TABLE analytics_events(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    project_id BIGINT NULL,
    event_type ENUM('PROJECT_VIEW', 'ADR_OPEN', 'CLICK_CV', 'SEARCH_CTRL_K') NOT NULL,
    search_term VARCHAR(100) NULL,
    duration_ms INT NULL
    CONSTRAINT chk_analytics_duration 
    CHECK (duration_ms IS NULL OR duration_ms >= 0),
    referrer VARCHAR(100) NOT NULL DEFAULT 'direct',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_analytics_project FOREIGN KEY (project_id)
    REFERENCES projects(id) ON DELETE SET NULL
);

INSERT INTO analytics_events(project_id, event_type, search_term, duration_ms, referrer)
VALUES
    (1, 'PROJECT_VIEW', NULL, 4200, 'linkedin'),
    (1, 'PROJECT_VIEW', NULL, 3800, 'github'),
    (1, 'PROJECT_VIEW', NULL, 5100, 'linkedin'),
    (1, 'ADR_OPEN', NULL, 2900, 'linkedin'),
    (3, 'PROJECT_VIEW', NULL, 6400, 'linkedin'),
    (3, 'PROJECT_VIEW', NULL, 5900, 'direct'),
    (3, 'PROJECT_VIEW', NULL, 7200, 'linkedin'),
    (3, 'PROJECT_VIEW', NULL, 4800, 'github'),
    (3, 'ADR_OPEN', NULL, 3500, 'linkedin'),
    (4, 'PROJECT_VIEW', NULL, 5300, 'direct'),
    (4, 'PROJECT_VIEW', NULL, 4100, 'github'),
    (NULL, 'CLICK_CV', NULL, NULL, 'linkedin'),
    (NULL, 'CLICK_CV', NULL, NULL, 'github'),
    (NULL, 'SEARCH_CTRL_K', 'docker', 120, 'linkedin'),
    (NULL, 'SEARCH_CTRL_K', 'docker', 95, 'direct'),
    (NULL, 'SEARCH_CTRL_K', 'WebSocket', 110, 'github');
    