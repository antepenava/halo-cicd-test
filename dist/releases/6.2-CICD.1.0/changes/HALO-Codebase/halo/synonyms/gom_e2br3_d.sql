-- liquibase formatted sql
-- changeset HALO:1764328967211 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_d.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_d.sql:null:f245045208be5a97b6e2c1e0a6831cf66acb7f03:create

create or replace editionable synonym halo.gom_e2br3_d for halodb.vw_gom_e2br3_d;

