-- liquibase formatted sql
-- changeset HALODB:1764329632500 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_process_review_comments_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_process_review_comments_fk.sql:null:3867b60d1c4fb42874a56e897965bc23ecff9db5:create

alter table halodb.gom_process_review_comments
    add constraint gom_process_review_comments_fk
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;

