-- liquibase formatted sql
-- changeset HALODB:1764329247158 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_sender_local_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_sender_local_code.sql:null:66103a1df2873092474fce3d4d52faffe16f1ea7:create

create index halodb.idx_mpd_substance_sender_local_code on
    halodb.mpd_substance (
        sender_local_code
    );

