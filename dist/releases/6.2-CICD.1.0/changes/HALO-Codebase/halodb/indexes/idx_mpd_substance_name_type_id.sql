-- liquibase formatted sql
-- changeset HALODB:1764329246791 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_type_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_type_id.sql:null:ca260b1e680fef989d7af5e8f82d51a6b311cbf8:create

create index halodb.idx_mpd_substance_name_type_id on
    halodb.mpd_substance_name (
        substance_name_type_id
    );

