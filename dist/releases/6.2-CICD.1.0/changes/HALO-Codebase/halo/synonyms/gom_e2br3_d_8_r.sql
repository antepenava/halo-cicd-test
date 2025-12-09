-- liquibase formatted sql
-- changeset HALO:1764328967770 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_d_8_r.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_d_8_r.sql:null:0b70ca183f64bd2c668b0b16529e20c41ca2935b:create

create or replace editionable synonym halo.gom_e2br3_d_8_r for halodb.vw_gom_e2br3_d_8_r;

