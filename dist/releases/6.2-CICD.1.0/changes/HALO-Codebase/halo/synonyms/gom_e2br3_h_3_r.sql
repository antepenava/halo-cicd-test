-- liquibase formatted sql
-- changeset HALO:1764328969811 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_h_3_r.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_h_3_r.sql:null:2e4f3f8d0ebf8f83fade112d87ca95cb31a132a6:create

create or replace editionable synonym halo.gom_e2br3_h_3_r for halodb.vw_gom_e2br3_h_3_r;

