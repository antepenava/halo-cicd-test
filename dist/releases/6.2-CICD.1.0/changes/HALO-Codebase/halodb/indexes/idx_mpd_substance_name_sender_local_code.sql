-- liquibase formatted sql
-- changeset HALODB:1764329246661 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_sender_local_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_sender_local_code.sql:null:f327dae50e5bae4cf328d64a8f6bf5775c777901:create

create index halodb.idx_mpd_substance_name_sender_local_code on
    halodb.mpd_substance_name (
        sender_local_code
    );

