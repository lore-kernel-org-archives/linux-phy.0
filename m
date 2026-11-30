Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8951C606A31C
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 08:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oMiNIuCr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bQOlEoy2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XDphL7mr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wXdUT2SRaVK98H0hATAxRiptZEvkKr/L8Pzp0ZVQq94=; b=oMiNIuCrLqTaxJgztxn8eebyAE
	A+IYeIZsuds++3pDhe8V0ok9W7sSy6YICjktj3iEd1F3STRVWhGc6VIKsj1wPhIqOe1z7LAhAbmS0
	JlAVT5JQMGgY7A7Irt8ifDGj5rimLMMmMr6E7WgWEzaVzDmw6W9sx4J3pPKiWlMUOoBdezbpDdTjz
	8ZDxebpokHKlHbhP2rH7ZEc69qeyeY01JmKW3cBZ6jii2w1WiZYx8KxTi32MZOigRTrv+ogiG0YHc
	U3Xl+N6nQT1OUojGs2sFBaGQxPhVMFPXzSdnjmq+Tn2byPWb6eXQJ6IES4XM3/hOKZlR1k21HxBs7
	hYkS2o9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwvv-00000003nXi-1DPR;
	Mon, 30 Nov 2026 08:40:23 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwvp-00000003nWK-0MLM
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 08:40:21 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GFsq2039594
	for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 08:40:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=; b=bQOlEoy2klWIOKsd
	bVVRjwvL9Xeew0KgEznX86oo3m6sjG0MejDlMvdmGV3q9/uBwF1rQXeaAfsjyiZu
	q1LWyN/Lk7ZbzsvoAT9ljOp5JjK8xtFF70CpZdU4+gXcffWD4ZvqK0t5OUfZ4xH6
	sjbaKDoE/NLpE0rpy+PM1olMpf+vDaT/LwEBOJxDfhmKvfM1TgEQNkLC8AwhE+fZ
	boMh50AzhFxCmitovUaoJhntPQl30WPQYrnB+jCWpixpxOGC+Fs34Edicu1GU7mz
	rPqOHkfIudy/VWRzBbKj3rhWxoF+HayXOAuUlgMBxQN4843LY2rgapj6A0qnYwyJ
	xx+mcA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qurrf6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 08:40:16 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d3ad11f50so14244931cf.0
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 00:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028015; x=1796632815; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=;
        b=XDphL7mryLOFgtZIIoxjbT50pUsv3lPJsWgJyt9JQiGA1nBLxjjyf+GXpnYABArZgT
         ZEsFCmiYiockt/m2yp0iCbl6PDRo+m2UMFHHiX3vZ8DcAIDD9T5GDIpapvobIIRMozvj
         ix4GWoT1X0mjXoZMteRi4L+hujRnqPJ14ofdG+PljQDE03PmxJpYhD6fH/DryQr7ra+e
         o2AedtnWu3cKteHmmU5b13VINRJYfh/CE/u/BTYHO/hSxc5Vg/FJa3s2SoK/a+YIIEgs
         jie9eq0VEfBr52Zni3ydv0JGjujeVY7rKQiL2ovcVULCXARPZK79ujUv1VwcNVbfANv4
         gu6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028015; x=1796632815;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=;
        b=QPeFgnO/t8l1VE83XYWkeCqdTMtHzSZMvh9Vfmw+tLbKGiNZi0AKJkA5gsN+pQmb1j
         qbB0dYjuL2GOCylhJdQ9dQVto6dFnMuiEKaGhX0K6rZNT/6aaIcHa4WVQ1tPXHWlWr8j
         V1k1M96K5Kf57NbIBl1YpaY5maA2LFvHXV8M+hmD5ZP3NSwHc+mrNU0k9JJfAnZh+OLT
         Hdpg6sIm8hG7QsG+VT6FK8/6AGlICESKz0HiF5kPH5NN+uGb1uSlW3ShrOXVRY8LXHKW
         G1nuh3176mo1yszCvP7zcc7C4hIkrmqqJ8zTMuZH9SUTCPgEPBvRq2azc5u1RLPhWoG+
         HK3A==
X-Forwarded-Encrypted: i=1; AL+hErGX+I7w7xWamZOi6XPFDNH3lOTPb0i403i1j0qBUHZLEAzOtZk4wjenQMCENkbJ/f9GS7ZySInqkpw=@lists.infradead.org
X-Gm-Message-State: APuU4Z/4Cv31rufDBtmfJ9O3oQhAVyw/zYcHEs5klSgils/TvkDnNfBq
	sPZT0ku0LVRsa+1WdJBKANmVkLpN2WsOVgTxqeAQb76wZO5akAUswO50Xg5jJKmw7DpyTngI1XD
	NRf/IONPL1F0/5Te2dtnu/7t3aFJfJa5ziOgIvkdbDVgiBhk7GCmFVQ0q8rQmD2TcCfYI
X-Gm-Gg: AZFdTZfy2SroDBgyHB6wZbntDbS/rD1dEtbgrKuL+4l2k3y5L8kMRglVNC8h9Fm9U5P
	1B7CJBqiBjd+LKBTpaZfOSGm3/eibT/bfGopWyzNXc/oHSzfgzWeFIhVQ8KeH8JjeitzHJkEknk
	n2+dhCAnr/pFmmi1bj26wR3vJGmpAvdVzV1yCYhHlp3tIQGQU9LvIbqZrHp1Rah9xIPssoiyXZX
	q7uierO0a/Ea8/fOUwoNFKwiq0xEDZYY0bQ7VZRJtmwJBA8jhRXBWVhmnZzizpp1NZBqUjvxc9O
	j4e9CKDL4V5Ij/OoQRTgxrN9W/cfUkiSzB56XViq9r1tJ175VzxVpouP7CXRHWZ4bTuvsMJL/xv
	FtNZ0iW5rn20ZSLQxe0c0vw8SGpIYvYOmzxZ6GOus0WoBQtClUv6lclsvcJIKrZps/3tIHxg=
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr580978921cf.0.1796028015301;
        Mon, 30 Nov 2026 00:40:15 -0800 (PST)
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr580978291cf.0.1796028014776;
        Mon, 30 Nov 2026 00:40:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b00117dsm1129622166b.80.2026.11.30.00.40.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:40:14 -0800 (PST)
Message-ID: <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:40:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 14/14] arm64: dts: qcom: Add Samsung Galaxy XR
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com>
 <20261125-halliday-dts-v3-14-5c8311c0b70b@gmail.com>
 <87280d80-9047-405b-8dcc-11276d34d2dd@oss.qualcomm.com>
 <20261127231445.3623202-1-lightofmysoul@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127231445.3623202-1-lightofmysoul@gmail.com>
X-Proofpoint-GUID: gj0qvlgsChOr4i7WfFYhPw-Bm2uEPeCr
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d3670 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=s1-vNi7zKW0dCdZMMZgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfXwypnmX4/bPvn
 YCtGOdWgseSiNkxnq/dY/+r4T/9rJ3QHhQHhgDnpkKuACo6iyI3YjXAnlmEmcqHhSmF9oFbn82R
 jIhp9kDYkvWYB/4dE4wHJQUY0j1HjTcCG3crELIiV6FP7pEK33ACdWF/+Rqil5spREVsaYggiTH
 xkw0lF51M0AyG5SqUlzmQF29SbZM5E+RCboPJkwh82wY2z67EFiFOtNmmq9pOvV8AJCcC1QeuoL
 6exiusYF9+ilW9LH0jrc+Tpgy2Nkla1BI3rd5CI6IrbQqajv61w6lFRGxe32Ux633lv82oUqlvZ
 RFBgwbZPxxUKqTujChO3dBmod5J11j+7Fq/KvkPh2CnOLPZnmrj+USnS5V+cyzyOrz4UDI0vZWu
 sOOZwnWP28CjgkW28aswLVV63WIUAEBZlTR20efHmEobDxE7tczFxOiJFMWKNJlC5eZF6Eyd5e1
 D6XcKGhES4STySuZOCQ==
X-Proofpoint-ORIG-GUID: gj0qvlgsChOr4i7WfFYhPw-Bm2uEPeCr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfXwF0ARlG8h0l4
 1kyZSll/NY4aPYFMMf3orMKO79MmVHs6lro4GWfeLEuQ7SrL6fqNMWDPv1EAv8ru2DrAnd3SCvq
 Xnz5AfRaP8rY27PeSoBpZBgzb/Ru9Ck=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300034
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_004017_142408_3FAD786E 
X-CRM114-Status: GOOD (  19.66  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/28/26 12:14 AM, Stanislav Aleksandrov wrote:
> On Fri, Nov 27, 2026 at 02:58:40PM +0100, Konrad Dybcio wrote:
>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Thanks for the review.
> 
> I've implemented support for almost all of the hardware in my
> local branch and I have found that the headset exists in multiple
> revisions.
> 
> So, I'd like to make a split:
> 
> rename: halliday-samsung-xrvst2.dts -> halliday-samsung-xrvst2.dtsi
> add: halliday-samsung-xrvst2-rev22.dts
> add: halliday-samsung-xrvst2-rev25.dts
> 
> The .dts files will initially contain only compatibles.
> The real differences between the revisions are the DMIC drive
> strength, the display panels and their supply voltage, so the files
> will be 'empty' until I send my sound and display series.
> 
> Is it OK if I send the split in a v4, or is it better
> to do it in a follow-up?

Do we know if all of these revisions shipped in production?

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
