create index halodb.idx_mpd_sci_ing_grp_entity_id on
    halodb.mpd_sci_ing_grp (
        entity_id
    );


-- sqlcl_snapshot {"hash":"8a6537423a97c23ae5b7c3b5c8de3d7f7c55c53d","type":"INDEX","name":"IDX_MPD_SCI_ING_GRP_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SCI_ING_GRP_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SCI_ING_GRP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}