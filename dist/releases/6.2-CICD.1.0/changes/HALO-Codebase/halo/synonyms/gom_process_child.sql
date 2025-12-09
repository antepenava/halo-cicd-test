-- liquibase formatted sql
-- changeset HALO:1764328974111 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_child.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_child.sql:null:4234842febac4c15f5aea595439f057dd84aa8b5:create

create or replace editionable synonym halo.gom_process_child for halodb.vw_gom_process_child;

