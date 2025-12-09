create or replace force editionable view halo.view_orgentities_minus_rep_dest (
    orgentity,
    orgentity_id
) as
    select
        orgentity,
        orgentity_id
    from
        view_orgentities
    where
        nvl(rep_destination, 0) = 0;


-- sqlcl_snapshot {"hash":"101baadf52f1ae6dc39cedbec61aa1c15167b753","type":"VIEW","name":"VIEW_ORGENTITIES_MINUS_REP_DEST","schemaName":"HALO","sxml":""}