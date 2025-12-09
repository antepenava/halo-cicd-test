-- liquibase formatted sql
-- changeset HALODB:1764329630234 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\fk_adr_reac_ref_adr_r_gom_e2br.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/fk_adr_reac_ref_adr_r_gom_e2br.sql:null:43dfe5bdf8a6b003bddc0a5f46b3eb1046054078:create

alter table halodb.adr_reaction_field
    add constraint fk_adr_reac_ref_adr_r_gom_e2br
        foreign key ( adr_reaction_id )
            references halodb.gom_e2br3_e ( id )
                on delete cascade
        enable;

