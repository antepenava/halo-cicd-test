-- liquibase formatted sql
-- changeset HALO:1764328969945 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_h_5_r.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_h_5_r.sql:null:d2c4bf532460364faef46423492f4339b31c8d6d:create

create or replace editionable synonym halo.gom_e2br3_h_5_r for halodb.vw_gom_e2br3_h_5_r;

