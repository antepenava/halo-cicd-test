-- liquibase formatted sql
-- changeset HALODB:1764329634564 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_initial_rep_info_hc_fac_rep_details_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_initial_rep_info_hc_fac_rep_details_fk.sql:null:b7f60c734f412429e43b6a321d06b8fd6856f63a:create

alter table halodb.mir_initial_reporter_info
    add constraint ref_initial_rep_info_hc_fac_rep_details_fk
        foreign key ( mir_reporter_details_id )
            references halodb.mir_reporter_details ( mir_reporter_details_id )
        enable;

