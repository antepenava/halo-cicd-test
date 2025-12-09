-- liquibase formatted sql
-- changeset HALODB:1764329243781 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sub_name_misspelling_owner.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sub_name_misspelling_owner.sql:null:f4f51aad6e0ac7adc38992a1ded4e13e770f1bc1:create

create index halodb.idx_mpd_sub_name_misspelling_owner on
    halodb.mpd_substance_name_misspelling (
        owner_org_id
    );

