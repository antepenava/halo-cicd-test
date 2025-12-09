-- liquibase formatted sql
-- changeset HALODB:1764329243962 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_api_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_api_modified_date.sql:null:35f245eb493e7a71512abefa80ebc649b5490317:create

create index halodb.idx_mpd_substance_api_modified_date on
    halodb.mpd_substance (
        api_modified_date
    );

