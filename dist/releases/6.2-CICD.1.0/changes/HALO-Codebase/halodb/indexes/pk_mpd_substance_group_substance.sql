-- liquibase formatted sql
-- changeset HALODB:1764329287892 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\pk_mpd_substance_group_substance.sql
-- sqlcl_snapshot src/database/halodb/indexes/pk_mpd_substance_group_substance.sql:null:aee5d5e9cf06519c0059aadaa7c31794b82a01f8:create

create unique index halodb.pk_mpd_substance_group_substance on
    halodb.mpd_substance_group_substance (
        mpd_substance_group_substance_id
    );

