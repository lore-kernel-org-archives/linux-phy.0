Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9EEB606A68D
	for <linux-phy@archiver.kernel.org>; Tue, 29 Dec 2026 17:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W9zEVFVk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hXh/+8ox
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XUop0rwZBRXmPy7sj4TArcwMZi6zO1yFv4BWQGXIffI=; b=W9zEVFVkHxnFHEV5vtX12QwER7
	h7fIBGp8VZU6iRy+Tj7SgBj9K/XKWbqNR9brfB0plzTvannKO2m6dJSmZUUBBOspzVEBAcuVY7BHX
	Z4VBAHQmIj+z1b5wjBkLXODfHVFMBRJ4XyDypf/8K+XY5+eFfxrrKAQJDQBBmUTHr1evYn7qT8+5E
	1mRRcDN5zr57XkIaTgtk103VBh8PBMdM8UN5EATx2m+gywWCIiMrla2ctQn87EGicyxR33bCfgzva
	yVPtauDVPBsjDGmLM3s3vdec5rbXFgNl3bz3wKDqt1qTpoEiOnKPU3PQWeRKrIhYJKePW4RDHn0xt
	lCzycbzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xibAr-00000004NCW-1x6L;
	Tue, 29 Dec 2026 17:39:49 +0000
Received: from mail-pf1-x461.google.com ([2607:f8b0:4864:20::461])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xibAo-00000004NBw-19tr
	for linux-phy@lists.infradead.org;
	Tue, 29 Dec 2026 17:39:47 +0000
Received: by mail-pf1-x461.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so2866693b3a.3
        for <linux-phy@lists.infradead.org>; Tue, 29 Dec 2026 09:39:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565985; x=1799170785;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qmRUldYLDng62bkWhtvNhzBGfGEk3F16NxLWDsaRT+M=;
        b=A7RbOZbsOh/wqkadD1oC4wa6FE9RqNrfoLR/5WQoNN0ss5Hbga+FePHILVPq4v2b22
         ebTUmtHhMR/8nwe4fqvMUmceyfAwcAo4seF5DqBetZBXQsvIh2aJC3EYk69BbVxbAg98
         Re5/UJkMexCxPIZhBYEvkrcunATwR4J3dFaSgSINZMOWyemTUa4VPrh9MTMcyZ7Ndqyx
         N/fZ6Y0Za8JY/ZVvRWWJfphzzwApqWhklWAqMuXjLOwQGlXLmm1ovfb4gzFHhCoh0TxA
         lCBVcp118JJ7/fz/tNfpTaQmdrk//ErF/sFoKeOCLjdqBDBtF4lCq0qLoZYeNqfqQ87k
         yWUA==
X-Forwarded-Encrypted: i=1; AL+hErGWJufzCLFfHq6PfcKASEoH6FayHXVYKJteQMVaeaL0rKsxQAJVLTVtIfhQr+b5gAosUBy0aocIIMk=@lists.infradead.org
X-Gm-Message-State: AB4q+uFH7yY4towPvGX5nM4qhUcDhxF4QZ1f5zaoYTVCBTWYUXBkUKOS
	0aze4iE7VwgBnbpia9vPAJofpAFN8F7nvfq/7y8IlrcL6mwl3WGBcWUgEao+OFSm/wNm5RncJWn
	8Ju76behvgEZu1AEABn+f2NDl9XqugzYORqipdFFrUGCbMARGuVscM3IFOeE/3+i9x/qbRCIJ9K
	4m+aZfrebVHiIXpyzadw6496kPKGRuUr/FZQuOT1dvl/L4zDpBOey+5mXNPiKadnqCWoH3UmyRD
	1keODFK3RuD/NI/ku9Vz0b/fA==
X-Gm-Gg: AZFdTZf082WVWNRl4B3RRTDcN32UUTIUpi4pOqhg+lvEegGCH24u6qTIg11fMTg46Sy
	R6uBm0JDvm7hOB7uOs59t15VLkECUTHby+3J+lzNKb0vcc0FhA0Kyf7k42E7FW0ALPnSiR6Zn7W
	Meu56LKuWBQQP3hOvYrwAxcDFPfI3k9NvaIo/mRu8DYyKliqV1iOJkD1IR5Mn1LNz5pOpKUEZNy
	Mhohq/HUtE5jaTnfckXEejsluLNQA2NskwS2Y8UNKy6FAn2eY7DrtSZnXiG4//MC39SGlpPIHX7
	stRzAla+v2xX601pVrD7xye5JTXTxVZV6p+0azFwPPeHjjtPr1jndlV4yJq7dvGRahPh85VzNiJ
	AThb0OZvYf0U5gaWp2pICr9tYVidE7p78zxLRW7hyCWpS379cB01zxb24TyDyPX72pxqmLrUfPh
	POKqcePi3hyYzM0ZJYV0kn/tECN/3lC1x9uEGYNNmgLX/SWDdKtom0jA==
X-Received: by 2002:a17:90b:28ce:b0:3b1:8380:a9a0 with SMTP id 98e67ed59e1d1-3bbbb8d9248mr17640407a91.46.1798565985321;
        Tue, 29 Dec 2026 09:39:45 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bca00e775dsm3783529a91.7.2026.12.29.09.39.44
        for <linux-phy@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:39:45 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b608b74904so6670967c88.0
        for <linux-phy@lists.infradead.org>; Tue, 29 Dec 2026 09:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565983; x=1799170783; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qmRUldYLDng62bkWhtvNhzBGfGEk3F16NxLWDsaRT+M=;
        b=hXh/+8oxy/RhVoTlQSRlLprNJp4dNpGSkhJVssa9SAkMd1WHu4ax44bbWUM1qFwoDY
         QaJ+NKFzNTo4wR8At6c/CezRv3Q0u3tsGmYxW51figwU5BrChYv39QI3jaXmcoUKwiph
         /bDnv8osurTDKovp2hN7s5F3qSUlPL3TCa+8k=
X-Forwarded-Encrypted: i=1; AL+hErG+JPZ8lcu2FEgTMuI5cLGct1emMHQrUXoaBXZDEkc+V+Q2YkNNl7iXxro7cius2JnEjZtgbK52nLM=@lists.infradead.org
X-Received: by 2002:a05:7023:e47:20b0:1c4:35ab:565 with SMTP id a92af1059eb24-1c9b731b829mr21403408c88.16.1798565983455;
        Tue, 29 Dec 2026 09:39:43 -0800 (PST)
X-Received: by 2002:a05:7023:e47:20b0:1c4:35ab:565 with SMTP id a92af1059eb24-1c9b731b829mr21403372c88.16.1798565982761;
        Tue, 29 Dec 2026 09:39:42 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm105820436c88.11.2026.12.29.09.39.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:39:42 -0800 (PST)
Message-ID: <6f1caf32-4813-4b5d-ac0a-d0ab604cff11@broadcom.com>
Date: Tue, 29 Dec 2026 09:39:38 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] phy: broadcom: brcm-usb: reject phandle arguments without
 a phy type
To: Liu Chao <liuc63@xiaopeng.com>, Justin Chen <justin.chen@broadcom.com>,
 Al Cooper <alcooperx@gmail.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>
Cc: Lin Qiaojie <linqj@xiaopeng.com>,
 Kishon Vijay Abraham I <kishon@kernel.org>, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261220061217.1720847-1-liuc63@xiaopeng.com>
Content-Language: en-US
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261220061217.1720847-1-liuc63@xiaopeng.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_093946_327745_EF48B427 
X-CRM114-Status: UNSURE (   9.01  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.0 (---)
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/19/2026 10:12 PM, Liu Chao wrote:
> brcm_usb_phy_xlate() switches on args->args[0] without checking that the
> consumer passed an argument at all.  When the PHY provider node declares
> "#phy-cells = <0>", of_parse_phandle_with_args() succeeds with
> args_count == 0 and never writes args[], so the switch tests an
> uninitialized stack value from _of_phy_get().  Depending on that value
> the caller may get the USB2 PHY, the USB3 PHY or -ENODEV, instead of a
> clean error for the invalid binding.
> 
> Reject the phandle before looking at the argument.
> 
> Fixes: 49859e55e364 ("phy: usb: phy-brcm-usb: Add Broadcom STB USB phy driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
