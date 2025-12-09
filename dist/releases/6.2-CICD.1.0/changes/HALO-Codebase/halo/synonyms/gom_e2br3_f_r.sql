-- liquibase formatted sql
-- changeset HALO:1764328968676 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_f_r.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_f_r.sql:null:e6a71fda46f886aae77e1027b40ffabb9bfbfec2:create

create or replace editionable synonym halo.gom_e2br3_f_r for halodb.vw_gom_e2br3_f_r;

