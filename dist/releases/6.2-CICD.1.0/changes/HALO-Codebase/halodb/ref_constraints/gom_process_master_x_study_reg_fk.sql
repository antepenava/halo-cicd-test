-- liquibase formatted sql
-- changeset HALODB:1764329632379 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\gom_process_master_x_study_reg_fk.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/gom_process_master_x_study_reg_fk.sql:null:1c05c831b4a562f012867a5e36b958e73ac3b11e:create

alter table halodb.gom_process_master_x_study_reg
    add constraint gom_process_master_x_study_reg_fk
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
                on delete cascade
        disable;

