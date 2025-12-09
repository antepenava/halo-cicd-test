-- liquibase formatted sql
-- changeset HALODB:1764329634230 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_gmdn_ct_hier_ct_code_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_gmdn_ct_hier_ct_code_fk.sql:null:e0ef85df28a29786b363e362544423da10353e03:create

alter table halodb.gmdn_ct_hierarchy
    add constraint ref_gmdn_ct_hier_ct_code_fk
        foreign key ( gmdn_ct_code )
            references halodb.gmdn_ct ( gmdn_ct_code )
        enable;

