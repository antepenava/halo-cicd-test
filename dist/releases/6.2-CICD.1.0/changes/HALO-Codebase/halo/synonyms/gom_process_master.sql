-- liquibase formatted sql
-- changeset HALO:1764328974510 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_master.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_master.sql:null:136bbcb688c36aa6d4a38174e858f157bac5a5af:create

create or replace editionable synonym halo.gom_process_master for halodb.vw_gom_process_master;

