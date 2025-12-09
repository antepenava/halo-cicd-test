-- liquibase formatted sql
-- changeset HALODB:1764329634031 stripComments:false  logicalFilePath:HALO-Codebase\halodb\ref_constraints\ref_adr_drug_reaction_adr_reaction.sql
-- sqlcl_snapshot src/database/halodb/ref_constraints/ref_adr_drug_reaction_adr_reaction.sql:null:283d70e2ceb015678431cb5420fb78700964db79:create

alter table halodb.gom_e2br3_g_k_9_i
    add constraint ref_adr_drug_reaction_adr_reaction
        foreign key ( event_id )
            references halodb.gom_e2br3_e ( id )
                on delete cascade
        enable;

