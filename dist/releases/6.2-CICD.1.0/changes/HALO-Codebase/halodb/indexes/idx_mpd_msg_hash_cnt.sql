-- liquibase formatted sql
-- changeset HALODB:1764329229972 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_msg_hash_cnt.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_msg_hash_cnt.sql:null:b2786091926cee5600ab74a9b4d0acc0b48962f8:create

create index halodb.idx_mpd_msg_hash_cnt on
    halodb.mpd_message (
        hash_md5,
        content_length
    );

