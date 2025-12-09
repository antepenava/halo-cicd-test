-- liquibase formatted sql
-- changeset HALODB:1764329246460 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_misspelling_sender_local_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_misspelling_sender_local_code.sql:null:0703d3009563e610004bd73158d07c08bc61883a:create

create index halodb.idx_mpd_substance_name_misspelling_sender_local_code on
    halodb.mpd_substance_name_misspelling (
        sender_local_code
    );

