-- liquibase formatted sql
-- changeset HALODB:1764329234751 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_term_type_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_term_type_fk.sql:null:5b4248cb649e97aea57f397853a33691cb818e6c:create

create index halodb.idx_mpd_pi_term_type_fk on
    halodb.mpd_pi (
        term_type_id
    );

