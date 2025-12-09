-- liquibase formatted sql
-- changeset HALODB:1764329239765 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_term_type_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_term_type_id.sql:null:8ca46484dfb5f16b7098e8b726ab41e5d604975a:create

create index halodb.idx_mpd_sp_term_type_id on
    halodb.mpd_sp (
        term_type_id
    );

