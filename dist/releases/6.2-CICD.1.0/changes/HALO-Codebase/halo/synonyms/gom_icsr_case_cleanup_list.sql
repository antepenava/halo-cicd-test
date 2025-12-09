-- liquibase formatted sql
-- changeset HALO:1764328971128 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_icsr_case_cleanup_list.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_icsr_case_cleanup_list.sql:null:8cbc7885fb15b522206a067e5561602840ec0834:create

create or replace editionable synonym halo.gom_icsr_case_cleanup_list for halodb.vw_gom_icsr_case_cleanup_list;

