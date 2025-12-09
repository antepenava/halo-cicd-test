-- liquibase formatted sql
-- changeset HALO:1764328978122 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_therapy.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_therapy.sql:null:9d3bebc9156f9fc0d5ff30c646508e1ad5c735c5:create

create or replace editionable synonym halo.gom_therapy for halodb.vw_gom_therapy;

