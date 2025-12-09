-- liquibase formatted sql
-- changeset HALO:1764328965005 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_dev_si_period.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_dev_si_period.sql:null:dcb65ad5624a97485b6fb8b66811c82bb4847bc1:create

create or replace editionable synonym halo.gom_dev_si_period for halodb.vw_gom_dev_si_period;

