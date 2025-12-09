-- liquibase formatted sql
-- changeset HALO:1764328967901 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_d_8_r_substance.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_d_8_r_substance.sql:null:d16a557480061ebac8e420a148348fd568b99f87:create

create or replace editionable synonym halo.gom_e2br3_d_8_r_substance for halodb.vw_gom_e2br3_d_8_r_substance;

