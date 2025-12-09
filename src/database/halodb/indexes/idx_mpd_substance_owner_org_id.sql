create index halodb.idx_mpd_substance_owner_org_id on
    halodb.mpd_substance (
        owner_org_id
    );


-- sqlcl_snapshot {"hash":"097b512ecb0362b68a2c631aabda440dca47d9ad","type":"INDEX","name":"IDX_MPD_SUBSTANCE_OWNER_ORG_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_OWNER_ORG_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>OWNER_ORG_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}