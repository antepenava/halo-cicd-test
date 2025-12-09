-- liquibase formatted sql
-- changeset HALODB:1764329246854 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_u.sql:null:c349443c07069b40c738b765ff19d06a5eec6f06:create

create index halodb.idx_mpd_substance_name_u on
    halodb.mpd_substance_name ( upper(substance_name) );

