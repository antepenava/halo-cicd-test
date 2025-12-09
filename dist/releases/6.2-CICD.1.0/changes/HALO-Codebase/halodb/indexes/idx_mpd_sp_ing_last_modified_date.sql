-- liquibase formatted sql
-- changeset HALODB:1764329237272 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_ing_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_ing_last_modified_date.sql:null:bf89398925870bf0968daa5b51bd253e40e79f8c:create

create index halodb.idx_mpd_sp_ing_last_modified_date on
    halodb.mpd_sp_ing (
        last_modified_date
    );

