-- liquibase formatted sql
-- changeset HALO:1764329002488 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\vw_gom_dev_si_period.sql
-- sqlcl_snapshot src/database/halo/synonyms/vw_gom_dev_si_period.sql:null:be8aee4c82a3b4a09b49bbd068524a9970865bb2:create

create or replace editionable synonym halo.vw_gom_dev_si_period for halodb.vw_gom_dev_si_period;

