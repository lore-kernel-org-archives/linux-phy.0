Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F4F606A31D
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4rRnnw5l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IUFHYoPX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=daX4GoQy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wxb3HV9Ck3LXWm4/YYg5neQxR3rBjvYVHIIvrvy946o=; b=4rRnnw5lb/E5rTmx+lMuh8mGGl
	873BedtjmgCCATYA1i8PkcQHLEgg0YU7+3lDdxEuWSg3pwaIN6As1oqVXNAUy6Nt+F+WRh24Y8jM+
	YCuktHyJsZbMtrKn+8cCjYm4bfrcR4cEWByn708q200B5YCcBRRbQDnd9xrEzcr1XVUq8a0RpulvI
	mL9zZv2wVHpZVUySzjGgjgRkPk+HQ9hZlllrtyxowjAm+1ibURRnxN2k7+ALU8Nxq7rf/delx24UV
	tZtDwF4Rq/p0ZhQwsqW8o3kfWFrfVWY49V/yBleFI7jVYzU894u4+Ku4hbgu8kKBH7D1rs7vJtN9i
	ADFZ4ZLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWJl-0000000BGtj-3Asn;
	Tue, 15 Dec 2026 17:28:01 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdWJR-0000000BGng-1afL
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:27:59 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwYNi604504
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:27:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YqhzpjMwdf9o9O0RDACezZuUAQ31E394QWSoAEJkCpc=; b=IUFHYoPXv2KKVRsH
	wYgIsdMOshUvPwASGQkcxuHDs1JXoZRfj2ek9AJO7MUDMjZ2ALeVKDE/M5QesHdd
	zDpzCpdfuJTWeLdEAlFgWUDqxdtxCiOBAwlE3hSAng1B6l8aLLIHL05ZpYia4xzM
	GGkZ9CZH5DHgwHN/IlEvUnuZ4s8tHm4tWp1R395OJJjLaj8WAZ/VTRR0X1zkxTxQ
	OGaoVgbejCeVNM3krED3Xgw5nPJPwSYEODW61UVGbnlPmjGd/MAss+cXa8Z07yKZ
	gtMje2PiklWCcZd179sWZvwdTezFVFcTqcy6Ud0EWZB/G/FGjXQN5GBJHvuhzyKK
	t2VLRA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd53j69-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:27:40 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f1210f6638so90543e0c.0
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 09:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797355660; x=1797960460; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YqhzpjMwdf9o9O0RDACezZuUAQ31E394QWSoAEJkCpc=;
        b=daX4GoQyLYcC9ufWgATBq1zEJXXptx9m8BzyCYGfqVmh7ioLLiKYHu+EbCNLZvu9zt
         atnwbxjcfv8lba9Of858NDtK2+86+VyUbTOYWmHrbrRg/U6E/lieTj+mmpiAU5emSK3l
         x6ZhgqXTYpZFfyS4PghvVLdg13HehKOv2qH+kzo8OJmn79zKHKvZuPHTNY0UWmzOYbEG
         Vj8HhZKbeaCL+RhWIBtd2i6AWToy0xx12cgWk907kHlnhiXLwWtCvitRFfFpnlS1jjqp
         thLp7PgobKjeq5d14zbBK/H2j7s7F1i7k9Grkwna0GsRu5JDWRQghVyoaFPQkMeqGCj+
         whPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355660; x=1797960460;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YqhzpjMwdf9o9O0RDACezZuUAQ31E394QWSoAEJkCpc=;
        b=kVedFqrbowt6onfWc6C84vDYASXZrxC5g2PozyW0F2kOB+Fk8gjI2+XIqV2KVdI0dO
         BoGbtkNVYFPqBB6xzb1SLrDm5bDFqgIwA5s+JPst5yUABOTUwQJEJF41EUKDgcxa0y/C
         lkAUwuHv7X4R960PZb2qiqqQTPGq5sdtr9dwjOHsKWt71RAbBD8WToATa1S2lUaUv876
         w7a3XhdxecaJPek+BDRz46ODlXI0hCPFv91roMtddNPMsPzFqpSq3BKup9wGERtALgBq
         LxAd8EghQiKa3i8C/M6e0c1d+IPulsuuurUiK0YF3KVkPVARp599ZOsnvIvRF2YxR1f0
         3eyw==
X-Forwarded-Encrypted: i=1; AL+hErGcxzUIukPv3C1wTo2T6q4XrW+K0G1DsYtq8WNaFXfOCO4idVEeOJPdLDOC99ZYiouGBne9kNQOx7E=@lists.infradead.org
X-Gm-Message-State: AB4q+uH/JVFRLQii39oAIKvBaCZ7ZP78Uj6W9uh1gIv+lUIL3N6TFLxN
	UmBDDfUeMuHUvhHhN6ux6VgG0GR4RhH6j1UE1Ok96kEnLDNHdxjXPLUu2PzN/jjREgZDBDX7o0K
	i78xNluYmHHtSy/bZGyT5ggupJnSbF/Bdjxj6uTlIvMf83YcDp/14T8Gk5FHBF4vSKUnT
X-Gm-Gg: AZFdTZcEsWs/3UBB6hqPLMAXo6AYUBQSqTw/7cb2ZlmlBbiA+MDFWKk1Pu2OlzsbXZd
	dFVR0Blq9CbhiWKqY/hB9PLwv4njZhRsuy08CfydQmjjzX56sgdUzYph9uQT3CIot5x6lrNrLoD
	VRFq6clVt6wuqi27Q/xpEXe19dZ6JTCP7JyUV3Px/OXUGzpf5y9yYjLA2B9TjiwCdx/+rCmsohD
	bGrwKqGMdykptsNq7//z6wgqErVpQVqXj/+NLz0aDUvVIqMzpC3ofD9iviuiRNVoOWrOK9WMgl9
	/91rVi5rZ+3KlJ4m0CsjNdFGyQGW8IU7942VgSWVrvK6XAp5KCYbkYwSUqmlEBFsZR2G73twc46
	4e25OBvnQAvEvMRJ/E3SSuhrjDbmFHQ7yv1ZsluVMADYjlMfCqCn02JijTfWM/bhmqltG4EA=
X-Received: by 2002:a05:6102:a216:20b0:7db:a33b:c095 with SMTP id ada2fe7eead31-7dbd0269627mr111529137.3.1797355659457;
        Tue, 15 Dec 2026 09:27:39 -0800 (PST)
X-Received: by 2002:a05:6102:a216:20b0:7db:a33b:c095 with SMTP id ada2fe7eead31-7dbd0269627mr111495137.3.1797355658939;
        Tue, 15 Dec 2026 09:27:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625f9fsm972094a12.5.2026.12.15.09.27.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:27:37 -0800 (PST)
Message-ID: <b5f9834e-2e28-4083-9b23-e136cada9896@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:27:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC DNM 13/15] thunderbolt: Introduce Qualcomm USB4 router
 driver
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andreas Noever <andreas.noever@gmail.com>,
        Mika Westerberg <westeri@kernel.org>,
        Yehezkel Bernat
 <YehezkelShB@gmail.com>,
        Mario Limonciello <mario.limonciello@amd.com>,
        Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, usb4-upstream@oss.qualcomm.com
References: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
 <20261124-topic-next-20261116-fsm-mvp-v1-13-a9b45c69cd38@oss.qualcomm.com>
 <20261201083618.GV953667@black.igk.intel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201083618.GV953667@black.igk.intel.com>
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b21788c cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=uDzOEVib7lFyEgTn5WwA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OSBTYWx0ZWRfXylOF1eXRduCN
 qvIVDalgXRbiXKG96X1CkKdXTN8eoxhuByrDzJKyFwMrW5iw5wmapjP5CUg28F/T1G7gdJW7zmE
 Zxtu6rVwKX5ushriMYeghhpiN5tntqVTgHj6JM+V8NV/oI+AREJXTlt5Vcy+C6CsFHZNQOr/duw
 +oalrpeIc1DhQ7KyBtB1Huq2tZeCO8iE1NLbFFQFlbz4XVLlAd9ez/AGFhzj5l4nsPif/UvMFQg
 sAwU2RfjYZN1ZWxUO0BSU9Bwm3Ji/MbuquQN26Y6U5EBlwKRPHKTYdMUOsRvLLO8mxS8zi/DOr1
 EzBng72PzeIGMqovWANsB5dgP+VuGRW5yYfV79tqWFPm5XQ5CgGG6s0TRQZ6XiW/ZF1lVmzEcEl
 5yB1mlObyIT4nqIAq9YR5oJI8cwQUP9heFSaHsNz9j/Lo1VkxCri6IlwnWkJ5IkyH6Qun/J65I5
 u+iVjNG8zw2OqPTITKA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OSBTYWx0ZWRfXziGdbrelBDHE
 PBgyVqhjpLcjKmQJg87H+8BFwA2I3l3ScNPw0xo9Ab8OtEySjpL0Hj2rQyGMYR4xQ5AFyO4GNcX
 8DyfMZGlXvGUexrgDXkGFdxLPh3zb+c=
X-Proofpoint-ORIG-GUID: 42rhf2JWnNo7YCxe_IRMQZlA1ykOi6_n
X-Proofpoint-GUID: 42rhf2JWnNo7YCxe_IRMQZlA1ykOi6_n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150069
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_092742_270615_FB9A99B7 
X-CRM114-Status: GOOD (  31.31  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 9:36 AM, Mika Westerberg wrote:
> Hi,
> 
> On Tue, Nov 24, 2026 at 09:01:42PM +0100, Konrad Dybcio wrote:
>> Introduce a driver for the in-house Qualcomm USB4 router driver.
>> It consists of resource enablement, uC firmware loading and
>> communication, Type-C infrastructure and power state handling.
>>
>> Unlike many other implementations, the power state of both the router
>> and the native protocol controllers has to be manually coordinated,
>> which much of this driver ends up doing.
>>
>> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> ---

[...]


>> +/* ROUTER_CS registers */
>> +#define ROUTER_CS_CS_1			0x4
>> +#define ROUTER_CS_CS_5			0x14
> 
> CS_CS? And we do have ROUTER_CS alread in tb_regs.h. If these are not the
> same perhaps prefix them QCOM_ or so to avoid confusion?

I know, I know.. The router has >20 register regions, some mixing
either backdoor-access or shadow copies of standard registers with
proprietary tunables and I tried to make *any* sense out of it.

"router_cs" is the name of the region that houses the spec
registers as they are (with the correct r/w semantics etc.)

I named it like this to say "register CS_1 in the ROUTER_CS
space" lacking better ideas.

[...]


>> +/* ROUTER_CONFIG registers */
>> +#define ROUTER_CONFIG_CS_6		0x18
>> + #define CS_6_ROUTER_READY		BIT(24)
>> +#define ROUTER_CONFIG_CS_7		0x1c
>> +#define ROUTER_CONFIG_CS_8		0x20
> 
> Also ROUTER_CONFIG_CS and ROUTER_CS_CS? Its fine if these match the
> datasheet but if you invented them then I suggest rethink the naming so
> that it's not that confusing ;-)

"router_config" is the set of proprietary registers housing a
couple of backdoors to a subset of the spec registers in
router_cs and some impl-specific tunables.

The precise name of this region is ROUTER_CONFIG_PROP, should we
go that route? (pun not indended ;))

[...]

>> +	/* The router alone can't differentiate between physical and logical disconnects */
>> +	FW_CMD_PHYS_DISCONNECT = 0x6,
>> +
>> +	FW_CMD_DEPRECATED	= 0x7,
> 
> This is not used anywhere so drop it (also ditto similar if there are).

This is the only public place where the commands are enumerated,
so I thought it would be good to plug the holes. I can drop it
if you prefer.

[...]


>> +	/* The uC is either down, or about to be */
>> +	if (!qcusb4->uc_online) {
>> +		dev_warn_ratelimited(qcusb4->nhi.dev,
>> +				     "Dropping cmd=0x%x arg=0x%x, the uC is not running\n",
>> +				     msg, args);
> 
> Does this happen how often? Is ratelimited needed? Maybe this can be debug
> instead or drop completely?

This is mostly a defense against the system being in a messed
up state.. I'll drop the ratelimit but keep the warn, as I
foresee the PM flows breaking a nonzero amount of times in the
future..

[...]


>> +	if (!qcusb4->fw_ev_rb_base || !qcusb4->fw_ev_ring_size) {
> 
> How this can happen BTW?

The former can't right now I think, the latter may with a
rogue/broken firmware, but I can check for that earlier.

[...]

>> +	if (next_entry_index >= qcusb4->fw_ev_total_entry_num) {
>> +		dev_err_ratelimited(dev, "Invalid FW event index %u/%u\n",
>> +				    next_entry_index, qcusb4->fw_ev_total_entry_num);
> 
> Same question about the ratelimit here. Seems it is common to get invalid
> events from the FW?

No, i can drop the ratelimit but prefer to keep the defensive
check itself since it's externally sourced data after all

Obviously ack to all the other comments

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
