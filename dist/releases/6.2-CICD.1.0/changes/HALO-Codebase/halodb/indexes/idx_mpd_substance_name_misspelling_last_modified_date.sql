-- liquibase formatted sql
-- changeset HALODB:1764329246190 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_misspelling_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_misspelling_last_modified_date.sql:null:dcd8eaff80fc6562a364a15d62620ad77786b118:create

create index halodb.idx_mpd_substance_name_misspelling_last_modified_date on
    halodb.mpd_substance_name_misspelling (
        last_modified_date
    );

