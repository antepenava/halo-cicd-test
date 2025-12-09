-- liquibase formatted sql
-- changeset HALODB:1764329288439 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\unq_mpd_substance_subid.sql
-- sqlcl_snapshot src/database/halodb/indexes/unq_mpd_substance_subid.sql:null:7741109c7abc506f366f3ce58d3ab630717732ae:create

create unique index halodb.unq_mpd_substance_subid on
    halodb.mpd_substance_subid (
        mpd_substance_id,
        public_subid,
        mpd_st_source_id,
        entity_id
    );

