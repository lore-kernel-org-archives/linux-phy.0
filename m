Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1881606A326
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 17:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=stqxseB1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eeVj77JR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jmyBIMxr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Duz+PGoVomFtz6jFt/zSBcTaxJ8QB46fkeqxZYg4MZU=; b=stqxseB1Mpu13nrKgRxo/tc4+H
	LqAjETqcNEa7jVXlb2kdv1984UAKPE6T9J/X7Fi2fcUgUhKWxVyv22pBbCYrKi/ABslQlc7cfJy68
	pyeYerKQYM1k+yIylu+VJBzvPWVfxf8HS1chD7hnI0Bu29wIFYFV6GRbcN7/oEC59Do0aMMTfgFhL
	rN5vK54ec+Qp6q8wOM7EsFfjq0iEae+jPp33SexR8UrFxsfGxtyhVGrCl36osuAjmn+TbudRk3Wlr
	q+tPy8pQKS3tkOrQguki2ncqfz1jf3WTAS8kq/170iCrutrMAdC7zmVjrmv/x+NE9aNFUsJwjzmCo
	lGTiUxlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac5j-00000006bxx-36OO;
	Mon, 07 Dec 2026 17:01:31 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac5h-00000006bxW-3hug
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 17:01:31 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV2um405509
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 17:01:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pENFuvbxgr3ZIU3Sm2EQKHldz8Jvt3rBGJg6A9MrVSQ=; b=eeVj77JRzJB9318L
	bcDFzKEid0misgdeLlTc/MsVhB/X0loLj880xSSVAQD+CpjuLGe9GfGpIvqCj85u
	ECsSEtcIgKzn3Sxkxp90xJHbnGnYwHXMx/a6Ao5eDA5mqJDU9JfQYCqjRS8d1vLG
	N52wbmrIMG1UnO3dagEsjuzSayGgCnl4dB5MR5I/zm6ASy2cGRfoLVvM6CUMgB9Z
	0DcYtSq850Bf022e/s6yiu+DtSd4aNOEMhPOHm0RVYHbpi5H4yL2KXj/ZMgyaVkX
	5Pv39bqu3NKJQchz5C/l8uScXy3NwxiKToHCSNkT9Ep7uaibRLk2W8aXMA65+w+F
	OpOwqQ==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew9enb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 17:01:27 +0000 (GMT)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57f5e0b92b7so232383b6e.2
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 09:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796662887; x=1797267687; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pENFuvbxgr3ZIU3Sm2EQKHldz8Jvt3rBGJg6A9MrVSQ=;
        b=jmyBIMxreAfE84ZawvB+ZGdI41k4XQdoy8upiZhepFE6WJLy7oPaJVcq5yQ7vWhBm+
         j2oALtdSTh9p5p318RQZ96u7wGbtUXOMn8KYvG0faMdxndDKTAOokT3rfT9YZLOqnUcY
         EUPiGbK61u6RMMLIW6fLR5E/ii1sLrIVkaopY5Eq/4lXz1PyOEarqIahHY+XiKY8xH+X
         LGWhe3Qn9A6VrG/sipsLXuOsj6LTJO9SO9sofyX23T/NHr77oyC+u1MJZJNNa4o/InHf
         KZreVN709I8o5mjXGbMC+/JucjSGL3InXF+Fhyrsi8BwQ3xdaFOrlmt7b4EpE51bAT11
         bcRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662887; x=1797267687;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pENFuvbxgr3ZIU3Sm2EQKHldz8Jvt3rBGJg6A9MrVSQ=;
        b=lfewHbXSMMfMb7VRgacd/V1pD9GP9NKLCFkg74GplcBA6y3uBXxfCamdklb5p9t0hF
         xA8td/hjb+/cdipvVwtGlul1xjIVVHKB9No1LtCx8JVYtytuJ/L2DIwFoEUdoP2dkVoP
         7saJ0nW1AcOtE2l9Qwd3lJmTCP3zahv5LJxTP0vxwZsU9TJOD7fns16Ph/To7Hw6W1nB
         DEX2U7ZK72ovJX8JOmWjJ7IYpH5UVPENOyzjKhGlhhb7VamH8OgjK9hDmxLHTr3Bg+Qu
         n7zAvhM0VDrnebMCSNinxtJTQVBWEYUDN8RQWe7P0nrXPUFz2nQfB55UqFa++lk7mBgQ
         YnHw==
X-Forwarded-Encrypted: i=1; AL+hErF9EN1YEs0/WKM/4K8oHz1s8vB/6HfOBpkFUw2ciOzCmPvE9TGgmk4LjHxXf1i6nASId0IFi9+2jDY=@lists.infradead.org
X-Gm-Message-State: APuU4Z82REtTpAriHWG3Y54inK4hOFCxEMGyciwJkzMa/reMXr1Kh3R7
	ea6DyVAaIzWn72dtzmwFVvBIzqK/FDZ2usYpVDxh2TYvKaay/xdK5yrQ1zNtfK04BRiGDHCjCQV
	55tRlB8lHojg0UfslOW+ytV38LaoQNUqI5acKV9amvtS5eWfSwkIcOOadkSCPjDw2pRbX
X-Gm-Gg: AZFdTZfM2wrBh6qKnKLy85Wc8uIhtCrgotl8hty9fGlYtddtaKeHkTe8QveL0F/gDho
	PRyFL6rCrxO5CKeFDrg2QtkNBxqHJ4y6nPDYKZSnV02RCGs8VBhFyGNrrtiakXLvk197+xoxyZz
	dbuNOS0VqmSNoMR5YjGL1rhiw20S2G0562ubpi/5mhS9Jiutwd9xsFv8fjQzi6s9HG1g+JDoA8m
	U5mSVD04IhD13C9YQEz/xNjOIKkmyZAsV4JRsv78MVl+vLkpfXcvneYVgPvfwZFLAtMnnQm/SHd
	oRT2/TZwtC7Jl/OPg/r0mB0q+aKMnptMVsXS39O0+RVq7jgtkpO5Lk63IRyPOgQiT8L3r2tn+94
	sZlgUOr/v9DZtHWWNqMah1IateqvB7MkUOqvu/vX++cHWF6gmbKhI3sAzPJ2bZZsPmXZb8A==
X-Received: by 2002:a05:6808:1927:b0:53a:5069:cdef with SMTP id 5614622812f47-57f33248f84mr11191493b6e.4.1796662886778;
        Mon, 07 Dec 2026 09:01:26 -0800 (PST)
X-Received: by 2002:a05:6808:1927:b0:53a:5069:cdef with SMTP id 5614622812f47-57f33248f84mr11191389b6e.4.1796662886081;
        Mon, 07 Dec 2026 09:01:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb4a07sm2982516a12.1.2026.12.07.09.01.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:01:24 -0800 (PST)
Message-ID: <4c624d11-4528-4b3b-937a-2a4e784de8be@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 18:01:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC DNM 08/15] thunderbolt: nhi: Add pre_switch_suspend
 hook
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
 <20261124-topic-next-20261116-fsm-mvp-v1-8-a9b45c69cd38@oss.qualcomm.com>
 <20261201074132.GS953667@black.igk.intel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201074132.GS953667@black.igk.intel.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfX71mf8vsOdkWM
 l93yCeMyV/MGnu0yelPGYWBtoe8OlGKCSTSLXhqVvfs4XVonhAKjIZ8u47VrP3nC9yzlGuGeEpW
 qxNef+wYfkPE67DiO3w3tUdowtWFD1QOl6WTLptK/II9bh2Ru8+y4+vfAhfb1485Uj6mzDWg9PI
 P0CNWOCDM/R7+9sACdO/8FcfEwrT4+Kptv6xt0tivmmUjcazE/PPSQ17dvDV2cu9PJHLqty1yyz
 yAtMPANPt4mh225cwTf8iP3cRxtEnkWJAPCYkIBcd5C401oBxLyR0oEef5thHR4EO+t8dMRVJb5
 DqzfZ0uwqMk+TkIDrzsSGgpPbzVszsOXwQ6ZG0dGvbO45M5tSVmlRvk2bKMaHFSPT/YoX6Fea1T
 vDsuZPyka3do64bxNX5keHsmXSd0aiypjo91PtnzDQ3rDDI7V/nw6IqXyoOqt6hH9k+dUvRadg9
 NbyWxRr/90b5cSqqCPw==
X-Proofpoint-ORIG-GUID: zuQkgW_axsaQQHT5WZ8WyFIQlLQd10Zh
X-Proofpoint-GUID: zuQkgW_axsaQQHT5WZ8WyFIQlLQd10Zh
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16e667 cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=huGu2ohtBsDwyC7offUA:9 a=QEXdDO2ut3YA:10
 a=pF_qn-MSjDawc0seGVz6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NyBTYWx0ZWRfXzbGBCcbi9b2M
 lVG3s3quyvagRD7xVhqHTpB9LOYt4AqjqBf7vk3/HgL6ceUZkljzDMrCzKyxE4NPU25DKClZHep
 IvKW8vVeAf+HSOIDUIB7L/IdjKDvWTw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070057
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_090130_127228_2BC4DEA4 
X-CRM114-Status: GOOD (  20.06  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 8:41 AM, Mika Westerberg wrote:
> On Tue, Nov 24, 2026 at 09:01:37PM +0100, Konrad Dybcio wrote:
>> The Qualcomm router firmware requires a three-way handshake during its
>> suspend routines as the OS writes the SLP bit to a connected device.
>>
>> Add a hook right beforehand to allow synchronizing right as it happens.
>>
>> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> ---
>>  drivers/thunderbolt/nhi.h    | 2 ++
>>  drivers/thunderbolt/switch.c | 4 ++++
>>  2 files changed, 6 insertions(+)
>>
>> diff --git a/drivers/thunderbolt/nhi.h b/drivers/thunderbolt/nhi.h
>> index 71f750451aacae6ca2f8cb37bd8ae7fc5a029818..9bafb84cf60adbdee1f1f083732719e951b88c20 100644
>> --- a/drivers/thunderbolt/nhi.h
>> +++ b/drivers/thunderbolt/nhi.h
>> @@ -53,6 +53,7 @@ extern const struct dev_pm_ops nhi_pm_ops;
>>   * @release_ring_irq: NHI specific interrupt release hook
>>   * @is_present: Whether the device is currently present on the parent bus
>>   * @init_interrupts: NHI specific interrupt initialization hook
>> + * @post_switch_suspend: NHI specific hook to call before suspending a switch
> 
> pre?

Yeah ofc

> Also the tb_nhi_ops starts to look like a collection of random hooks. I
> would really like there to be some logic in it rather that let's put there
> everything.

I think that's what every 'ops' struct trends toward, in general.
In this case it's vaguely "a set of function pointers that the
NHI driver can provide" and I think it doesn't diverge much as
compared to other function tables across "<protocol name>
controller driver" in the kernel

[...]

>> --- a/drivers/thunderbolt/switch.c
>> +++ b/drivers/thunderbolt/switch.c
>> @@ -3660,6 +3660,7 @@ int tb_switch_resume(struct tb_switch *sw, bool runtime)
>>   */
>>  void tb_switch_suspend(struct tb_switch *sw, bool runtime)
>>  {
>> +	struct tb_nhi *nhi = sw->tb->nhi;
> 
> USB4 side should not call into the NHI like this.

This was my immediate idea for how to synchronize this. There's
already a couple other functions (nvm_authenticate(),
tb_switch_add_dma_port()) that do it for the exact same reason,
to get the ops pointer and perform some NHI-specific action
immediately preceding/following some event

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
