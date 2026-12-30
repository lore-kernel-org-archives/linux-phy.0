Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A7D606A682
	for <linux-phy@archiver.kernel.org>; Wed, 30 Dec 2026 09:18:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AANbxDWo;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=VEI1shtg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MgFFKZWfOLsazJ88UZODaIzX2/qAKQMX+MguID87qPU=; b=AANbxDWoJ4lWAodCF/5DUauBOK
	nt/RXf9Dc4LpsRRw9TdEH4jmVagqn+HNBxNiDzaR3VQKrGvuuryEQKQ+qrH1ECQCUZ/3KC/20K3KB
	ribfXU4NLAWxQkFe5ijQaPr41TtpsRjcHhRDlnAJ9rWjHMceCepofB69OdSvAoGKbDpbJ3Qi+NQXW
	YUYaGQZNmHrvYAljX3xBRuCXmztL57+CSUdjfMdpKSC0aeHBnOX0RvL43sfUFcHQtCRYH7WzAiRlG
	S+iSqiD1/NeMTKTH4XuW/ZUPqC2wnfoEKZyrsLcRUItWAq3kK7DVDEBHmJhFDApWFAmsOhc8vogha
	HeQqk9SA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xippB-00000005KjQ-1kKE;
	Wed, 30 Dec 2026 09:18:25 +0000
Received: from mail-m81242.xmail.ntesmail.com ([156.224.81.242])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipp8-00000005Kj0-0Cwv
	for linux-phy@lists.infradead.org;
	Wed, 30 Dec 2026 09:18:24 +0000
Received: from [172.16.12.74] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72bab2adb;
	Wed, 30 Dec 2026 17:18:17 +0800 (GMT+08:00)
Message-ID: <793b211f-3870-4dd6-8778-3b8bf1f8aa6d@rock-chips.com>
Date: Wed, 30 Dec 2026 17:18:17 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/2] dt-bindings: phy: rockchip: usbdp: Add
 rockchip,dp-lane-polarity-inverse
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org,
 neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261230090012.347079-1-damon.ding@rock-chips.com>
 <20261230090012.347079-2-damon.ding@rock-chips.com>
 <sashiko-outbox-292548@kernel.org>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <sashiko-outbox-292548@kernel.org>
X-HM-Tid: 0aa2c63e3ead03a8kunma4f9515881580
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGRoaT1ZKQx1NTUhJGU
	0eSkpWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUJCSU5KVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=VEI1shtgivQh3uTP1P8s099wbCGp86IiAkRE1CKAKQKDX+sPkV8HA+nqYSpTqArHPzNPmZYMYHvcg2s56HKl5qtyJNpFSkBU2YCuIemcyEPQHykBgDYGHGjjRUG5PzFnyY59N48mPR2lx/J7dzpmWo4JPB88GDBTr/OMg8oH6l0=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=fJIGxkV4mUyTF0EZYF9lDZnpH17Ex432cw9L1RC/4hk=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_011822_723532_A8D1F4FE 
X-CRM114-Status: GOOD (  11.07  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/30/2026 5:07 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: phy: rockchip: duplicates generic tx-polarity
>    binding
> --
> 
> commit aa35b18de7aaa319e75ac64b55df7a466500a905
> Author: Damon Ding <damon.ding@rock-chips.com>
> 
> dt-bindings: phy: rockchip: usbdp: Add rockchip,dp-lane-polarity-inverse
> 
> This commit adds the rockchip,dp-lane-polarity-inverse boolean property
> to the Rockchip USBDP PHY binding to invert DisplayPort TX lane
> polarity.
> 
>> diff --git a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
>> index 89efaf005a7b0..25123b9ecb16f 100644
>> --- a/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
>> +++ b/Documentation/devicetree/bindings/phy/phy-rockchip-usbdp.yaml
>> @@ -67,6 +67,11 @@ properties:
>>         phy lane1, DP lane2 on Type-C phy lane2, DP lane3 on Type-C phy lane3. If
>>         DP lanes are mapped by DisplayPort Alt mode, this property is not needed.
>>
>> +  rockchip,dp-lane-polarity-inverse:
>> +    type: boolean
>> +    description:
>> +      Invert the polarity of the DisplayPort TX lanes.
>> +
>>     rockchip,u2phy-grf:
>>       $ref: /schemas/types.yaml#/definitions/phandle
>>       description:
> 
> [Severity: Medium]
> Can this use the generic tx-polarity and tx-polarity-names properties
> from Documentation/devicetree/bindings/phy/phy-common-props.yaml instead
> of adding a Rockchip-specific boolean?
> 
> Commit fceb17ac05e7 ("dt-bindings: phy-common-props: RX and TX lane
> polarity inversion") added tx-polarity and tx-polarity-names (including
> "dp") with phy_get_tx_polarity() in drivers/phy/phy-common-props.c.
> Adding a vendor property duplicates it and creates a permanent DT ABI.
> 
> Referencing /schemas/phy/phy-common-props.yaml# here (with
> unevaluatedProperties: false) would let boards use tx-polarity =
> <PHY_POL_INVERT> and tx-polarity-names = "dp" instead.
> 

Oh, right, I wasn't aware of those generic properties. Will fix in v2.

Best regards,
Damon


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
