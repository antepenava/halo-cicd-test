-- liquibase formatted sql
-- changeset HALO:1764328968482 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_e_mig_gtt.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_e_mig_gtt.sql:null:8cc8631b5486367a7e8dc856344b6bbbd1d29706:create

create or replace editionable synonym halo.gom_e2br3_e_mig_gtt for halodb.vw_gom_e2br3_e_mig_gtt;

