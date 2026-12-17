Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05AF8606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 13:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B3u/r0EL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NQCg/DlC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GMMsM0Ia
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=et6qdmMaePeRpROlfrA7KEqk5P8ZtrUKGgZDCQfX/kg=; b=B3u/r0ELAwAo92iubzOrKgLGd5
	MtGe/H9Zo0bTUsRP/KWuQEgSpcvbic7zcJVjUX2BiCWL8RO+rJq/S/8tUWhy0A+KW2wa3jD0+mCB6
	T4vCg/rLbp4xjhjgFaMUvte9xHNhbRbUsyrC+YQbXsg/dkxcWhQd1hqphy8E3HMgKpukFL9BCld4x
	np1GBiKwRmyL7FyUNm/1mA0i2vbNTp0rTSw7T5GRhb+0hFr50xKDYnlTdVEfc89VCNRsRpP7DT8T8
	kHd7BWk3iv9jKi4HHSWDr+i2ToX/hQIpnH4OK9HLTGdij2sHsQW//QmGspbWYkul6Ya0VOJS/vFwG
	/Wvx6M+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBTE-0000000GrjH-37nn;
	Thu, 17 Dec 2026 13:24:32 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBTB-0000000Grhv-3nPk
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 13:24:31 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQP6h3289095
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 13:24:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SP8lbdxdtvtsMiFiQQHIG6qsCOK9JN6jJ0PW9AJf3hw=; b=NQCg/DlCzfRDcVUS
	xAYyB5Vvkl8LEpFGDgvws4ov49QuIWes5Zyaf2mShuw9RI2QODLET+hO1eUsMf+z
	aSuFS9Nzh/e0+eNLXeHdwxaEs9XLQ9PjF0Nf+QYufmT8dfbp1OLe+FP0JbMV0FSW
	z/OZe0EuoPiYo2+DFqm5ozmv3sgGqCF6WLJiO7xvZgYi6MWcuX9EBFH2XFszEI4L
	pl+RgDCtqilsYvpPsJeePi6Zup44ciIAQJgcReOh3hOm1qzStq2u4mcx35iXJnhh
	iecYQqtor/c1q61YM7NzmjENROYLY6JHw8dHYDq62MKC0C/CbtD81jp3Z26ZoZ9T
	QEX3Zg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhc5w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 13:24:29 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so560249a91.3
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 05:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797513869; x=1798118669; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SP8lbdxdtvtsMiFiQQHIG6qsCOK9JN6jJ0PW9AJf3hw=;
        b=GMMsM0Iagb7DZJsaVy9Upi2M0I9S0fkrBqInEClokeI8vjuvAjz4Z5+3HPOuMI04QE
         PaFLOPtQTvmqYZsenLq8ALkM5Gn6ypQ4CMMhvSFLlw10e8idaJWAL/Z0cgRbAFoW9fda
         IrnD8DLpLhCYYjXHGsxyr4IImRkReMcPAK5NG1XuGzHinRTghoZ9MJeHVuf8Elj0/4wl
         5uPpll1kRXrn0aF85JRQm7RGckW9AE2Se+Ggws8C6pfF8jQh8hT/oDFhzuc8D2uUMSmO
         +a/ieFmG6CTyZhF/Wc4tkiTdCxT1mqxSZt9qjIe24w2Hvk7BA6BAAwxq7A28LUBzkXCk
         M4ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513869; x=1798118669;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SP8lbdxdtvtsMiFiQQHIG6qsCOK9JN6jJ0PW9AJf3hw=;
        b=lV3az6AYBHCh3AUxQNDc/KlpeL9CoHMFw6Z0rjfiC5cnz0P7GdpDh8mlzwS4AC11Pb
         T5sjJmxlm8kfUZNcvuTgzBBW/jq4CXjSXlk1Y80Qy4MpiQMxhvhnsS5Djlwdt1Ai8VT4
         jJ6M+ciqGilk4e1h9BJMKLmom87sEt/YHO97e5QMZK+Aw/jkzLgmd6KcFFFsoP77XUdw
         uOEnX2LI5FxUik5YWl7xJGsZ5l63DTxyEI1GzRFHUldZgf1WW+8jtfzOsb8/u2mUoyIi
         UjStPnPXmkhalt2jsO7qSAHGBBaWf+xNOCzwJlUAnCCVv7nO8Yg6J1O72aCRCso7DFee
         qjUA==
X-Gm-Message-State: AB4q+uG3hZaRJ6lHr1SfYggcerm2uK3NNNzfqLI1mY6JwjseNPhP0nxE
	W3CTZRc0a+wLSXAQYwXdcdbyZmX2poWQn9tdkJvQg9ToJWuAYiuZlrDtsNb8WtQZgovFPlktNA4
	RSeMbk56leA6CjI6kGDihvex3ouFE4JxooSsxHiHzzLcf+IobnfTmLLtZXUgCIUVzeVEF9NqvDp
	zX
X-Gm-Gg: AZFdTZcE552VljIfk/OL4MjJuOdsrXU4k6OH1OL239MRxk4T57DaojA2RmxSChO2U9g
	tMQUotJHri+YgLPlKx5xpimBTs4vljf1Rzt0Cn3/k3t1uEXpyPWR8GXe16jDaIhfx7GDshiWg8x
	QuckBo4Q/3uYHLRMTa2cNLIx8NbKmnrwbe1CqasMU6Ym0tBQzy3aMv0TlHKppVAPk7OniJGkTjl
	YOI/aFjRULDUgcCqHsqK/o5LsXYNBDdz91XhvVFI6gp3iyyo1orml7cPk7yZg1tOh0GUklH1KSv
	srEc5PIH2qtbe1NSnP6aawkEcAtDdeLffWNsguJ53+oZOlh7Flh4M7r1uszz28CPzAR6d070Nt7
	961UwuVy/RTV7hLnPwA4BOZJ1OXMmiFC+LrfZrdDreet+kAXAPtVG1Uw0b/ILRY2lk1JLrOdsgl
	wAC6tiA5GIWNTQ
X-Received: by 2002:a17:90b:48d0:b0:3b8:a67d:ba5f with SMTP id 98e67ed59e1d1-3b96fe3773bmr1356746a91.15.1797513868572;
        Thu, 17 Dec 2026 05:24:28 -0800 (PST)
X-Received: by 2002:a17:90b:48d0:b0:3b8:a67d:ba5f with SMTP id 98e67ed59e1d1-3b96fe3773bmr1356723a91.15.1797513867986;
        Thu, 17 Dec 2026 05:24:27 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm16791716a91.1.2026.12.17.05.24.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:24:27 -0800 (PST)
Message-ID: <3ed51481-95fc-4508-adeb-782f977a39e7@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:54:24 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 01/10] phy: qualcomm: qmp-combo: Add DP COM v8 header
 and fix register layout
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v9-1-d3562462dfc1@oss.qualcomm.com>
 <sashiko-outbox-275295@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-275295@kernel.org>
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23e28d cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8
 a=Bl-M3nNObOA2T15p2IsA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX7VlG+Gt0GG90
 YOxVWuTECyazl+pQzfpnmU+bJOrcJb1VZt2kPm5hXvv6kQ8eP7OTjD7TG4xpd0fONzkSv1L2lOR
 bcBgGmZdKm/gLyzA0rIeYMJO7IO3efA=
X-Proofpoint-ORIG-GUID: m_Xwj27RufSwrLPLFCg_VZd9JTQrNRQp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfXyMZya11xn8Ly
 gkadJQ1+hq8eBOpWu/weWHI4dg7uhBkctVShsCFinGBaEYsF7AyWL87k5ewAq+08yd3+zr8mGne
 5ehgeZO5hfWAvSROb9E/fKtBfa4oOWmslFX6oPwHOMXI85aYhhtCVWktraGM/ItqvtGH3w2+L6O
 KNROidk9mjarsdC2H6TMTCvf6cVl3QkffDUoPgmWWuL0im54rSHlNHOEoXCz9FlntEo6gfwJHWD
 bSzujdk/k8WbiD5J5R10j6vt88gdsS1qj0quwMvKvaYWFNgnbdH9YNh0QBXyzXPulDruPuYVFE1
 63g8eqr4C4b4hKOgp3FwyUMIEimV/FAjIn5/tjYO7UoWABGSWn6RwticBu6dcTEeQrFsBfoF5we
 dTkLutnky6QSeUXiKAiCUNexZ8wJqOd7lFMN6LP0W6dQfsdfs+qJvUdVXUdpoS5EtCs1PqKmJfa
 AlxBbk9bCOmS59mQnTw==
X-Proofpoint-GUID: m_Xwj27RufSwrLPLFCg_VZd9JTQrNRQp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_052429_961466_E6B62505 
X-CRM114-Status: GOOD (  12.94  )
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/17/2026 6:37 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: qcom: commit message claims to add existing DP COM v8
>    header
> --
>
> commit 3fc0a778d54cbd0191d9fafc7e52a827dbf587ff
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
>> phy: qualcomm: qmp-combo: Add DP COM v8 header and fix register layout
>>
>> Add the new DP-specific QSERDES COM v8 header file and update the
>> register layout to use DP-specific status register offsets for
>> C_READY_STATUS and CMN_STATUS registers.
>>
>> Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
>> Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>> Fixes: 5b289913959b ("phy: qualcomm: qmp-combo: Update QMP PHY with Glymur settings")
>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
>> Tested-by: Luke Macken <luke@phorex.org>
>> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> [Severity: Low]
> Should the subject and commit message be updated to say that this patch
> includes the existing phy-qcom-qmp-qserdes-dp-com-v8.h header rather than
> adding a new header file?
Add means including the header file not adding a new one.
> The diff only adds an #include directive to phy-qcom-qmp-combo.c; the header
> file itself was already added in commit 212cdedcac11 ("phy: qcom-qmp:
> qserdes-com: Add v8 DP-specific qserdes register offsets").
>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
