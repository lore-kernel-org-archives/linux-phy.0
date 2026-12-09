Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80535606A330
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q5lxKW/7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HOaELLWS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jXyF3tWC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qidwrRB/q5sjIUNh2R/xebF6em4TAIY6VYg/MP/9hU4=; b=Q5lxKW/7AcxWPIFGZGSuB46z2S
	ObOwPAaIHRj6NXq7wh99BHJuOP+VxypC+hNbKJgsj8v3H4qMN9YF9XOdX8xIjDO/EkjDzJ+m+bUXs
	3+T5uEJPd88zmCT9izVS61qLIt0PE8RhYGbzx8w1rQgWA1pp+QFyiyM3ODEoEgIayH6R7EBWnO5gM
	fMZNIMPS85LDqA00QZRWoNZpGQMLZ5TnkEGUsODzAzIQaTXwOKeGudt9+/M8MOjNJUrPcP1mcBoRR
	74q14uqtTqLCbaVrcuLX8c9Ae1Jy2umTbQaEglLoznjbmL2bhdW+VdJOMChEOtsHNqBw8E40mbpRX
	nqj3F8yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFz9-0000000Bsdo-1Azh;
	Wed, 09 Dec 2026 11:37:23 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFz6-0000000Bsd6-0W93
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:37:22 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASG1N2324392
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 11:37:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rkWswRgdRmJHeD46RR+30upX2oupB8Im+oNAdO7nKB4=; b=HOaELLWSJ/5ztYC9
	gxQA9OKNVONZBGpkNhYLgo0s8gJUwT2bPOIvYowTLpnRxDSIYcnqFe45vMvN9lam
	wFJqD52s/VT+CJS4cF0DnCkCL9Ce1CuLfQ15vGVI5P5nKcaqdxiRzdQz1VmGBd4n
	sWYmjdYqEfYOsyH+a5YUXtv9IK1T1DJVkuBJWnAEL6aOiAPX5tfaqwGRCq4SOZHC
	Xl2GSlgQ/Q/VcCEhVRkEsqQ7ncBtULp44rdEFJuSVQeGDoLEq/2fg0580MVtnENA
	0YlC/91RFM6xrYDCTlyP09SM1Q+WVMDm7CC8lHZ7hP746q3EV6jQlxthWzWbVFq0
	5p3MEw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amh33e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 11:37:19 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04580de55so5182385ad.0
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 03:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796816239; x=1797421039; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rkWswRgdRmJHeD46RR+30upX2oupB8Im+oNAdO7nKB4=;
        b=jXyF3tWCjlXgELGW2DDrEu62EXRqsBSiecpJ+I6MljXibFqbm4Y16Vmb1pgjZkc6Vt
         qWEF/WOlJEWvHmFE7tSfdfpSOBtxImIFaDUs2B7TpM8NceTxHUk4gzXnfo7rSKdnD3kV
         T8UL4CX/PH21VA4it1rH4m0zpJpjBivU2Jp+NLitaddPKz9zCleEH76NFUhr1WaqD4j/
         GmE2M1ftvreBo/jy7FomkyDT69uPHft+aV6d2IgZTmTZELX4sBkIrtTXEm6nuxoLt15E
         ixY/eZFoSsdD9i9HUR95ahTmCMre6RvlGWnBVr/uxgygcIQiq+NzCH+Miz0wV9iZH9UO
         wcTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816239; x=1797421039;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rkWswRgdRmJHeD46RR+30upX2oupB8Im+oNAdO7nKB4=;
        b=RG7db/ycMBBhXIWpA4uRzzzZ6wRPHB7l6xb+WIZZUurfob+GzmLXVouqW+rRA8kTnv
         DoaeoSE3viUjYhDzTLRr2ZZAwtovDCppS5L+iv8G89c7VJsVaOd0/RzU9O0bawZPJ+qC
         ghlUoLXTSES7Ek0iAzbAnQ5GpabVqYzet+n8U92urCP9zmIF5BdHoLBxGdXjC2za0j5Q
         bvZRIT0gbCCTNF5Q1G3ZmgD8iOFWVs+nl0oVfEZigToIlHu5AjZZ9lY4Yi9+crTtu11X
         7vcXvkcIXiwyLlR05rgL/+iMpW2iH/iGaNcJTzk5SIalHVQ+AuSOIPM4AUM44JIvWhMT
         re5A==
X-Forwarded-Encrypted: i=1; AL+hErF4E3PMyHP+ivmeDPBIeF7Deo34pwdaSnJul0lOdSXp3wWikMLPsS67HKWEeoqCO8Wd3szyz40izYg=@lists.infradead.org
X-Gm-Message-State: AB4q+uFmnrSt6uoTs6oFkN71N50tCx4Q/hDaD6DdhUa1n6u+h8hAG2Bp
	/VmJVZaVY9mQHQBaA/KoPXvsVEEoWWqYCIGOKKsjlMxW8vNIEfl7Pf/rzTgeaGY+EyTW9Cj91iE
	e79/FYbdPm82/rZtAhCh5mVNU9ikX0F1o7h7NQZywswKSZk6S1Ai+jc1qKPVgRpD78HvF
X-Gm-Gg: AZFdTZdf29YHiLcpr3OT+HZrbLK5JV8PxmU5eEYSprRPcCY0gJ9cRpPyo/CvOMVbd+B
	fKTXePUZ9dVGNfjzgFv/5a2IuoiPXVuySU1oddawO5H4RGg63UyK8G9ordMkV9+80SCQlM5qrOr
	Wbkj5+r1FAzINW8+UUyXC8INiOU87d9zMYBmByDPyt+jbDNsKimY0xNeOpnucZWPcnis5WsPPIg
	k/FihIenPeIKa7oEiFlKx0BxYhnq1sgrkafZszC0PVmrRrozOPPVr/kXPDg9squd5pak7kZKt3X
	hmljFHD8ZDMIJvNMwAzwO6+HJDp4L1PPaOG/H3q4K0ChNtWr28g+HkbS7keWUfWxhKp0k+l/+f6
	wkHMCOuSZZNr18/ij5Dt2V1OAXiDmm68w1Jmc1IxbDkBET5ng7L2STwov9Vv8zytmaY7eAt4WNv
	vRTezWOhf9qljA
X-Received: by 2002:a17:902:fdae:b0:2ee:2557:4069 with SMTP id d9443c01a7336-2f42c576639mr23200115ad.23.1796816238769;
        Wed, 09 Dec 2026 03:37:18 -0800 (PST)
X-Received: by 2002:a17:902:fdae:b0:2ee:2557:4069 with SMTP id d9443c01a7336-2f42c576639mr23199785ad.23.1796816238110;
        Wed, 09 Dec 2026 03:37:18 -0800 (PST)
Received: from [192.168.1.15] ([203.212.209.163])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c412495sm14707915ad.74.2026.12.09.03.37.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 03:37:17 -0800 (PST)
Message-ID: <51d32800-311f-4c87-b9c6-1c83f39a9e86@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:07:12 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] phy: qcom: edp: Update v8 programming sequence
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Christian Cortner <ccortner@gmail.com>,
        Burke Cates <burke.cates@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org
References: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 0dKpsGQqXwpcRVaceOwrNjss6_wVEbZ3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfXwPtsZrrCBnot
 0pQEGVAFzcBhUzrLEERtgB0AclJEP6tcoGNCijKwDYgPRIH1bsGLiOR4Qdn0PZzLqkY3lJhMd59
 08dw5i8ze+6c0q7WjycjtCZ8AclzesAxAhm9OH+JUBE1+JyxAhzWfLEGw42NLasFd2H/BxWMAFp
 l+rU0cwMhuhjiBkgrdvuVI7slPPzemzBWR3W/ytIE3khuj0C/SuDJyKMEEE1aZgMS84oyu9vXeA
 gaa2A/P7lOxzmxv57xhBDj1YsAcagzAF+lAGUGT5Xo1SGgfW1QmqOUTaJochda7XO/8+dlBaNpa
 FFy/KNFzJ1o7f636tKp+sKBBudnScd0Mmm44K4+PEQi8FlAqO4829tdGbbKaSgTLqGCRsxYOOxv
 Xc/HaEhjbwufXFreCW4A4gKRmaPJZkiArBEf/nQuZ/gWl6OFiDDc6vGT6xnv0OXQ3F7hRKcit9b
 TXaf7+/S9EjHK8NDFEw==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b193d6f cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=VoKiTeCIJavVAOBWSpAthg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=i6b08jYPgf9hlKoMg_EA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: 0dKpsGQqXwpcRVaceOwrNjss6_wVEbZ3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX37ON8f6LQQU0
 YxfCWYnTjxfo8chXcO/BmY+56+w9h1BjG1u6vjdG3QLJg3p4+uOq9SV7CnpJcDAVDMox4xjG0xK
 HbAUXhLn0JthvUyAbZYB4AVjnesXPIM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_033720_170116_762AA1A3 
X-CRM114-Status: GOOD (  14.34  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/2026 1:27 AM, Bjorn Andersson wrote:
> The programming sequences introduced for v8 doesn't work other than for
> 4-lane 8.1Gbps. For 2-lane 5.4Gbps link training fails and for 2.7 and
> 1.62Gbps PLL lock isn't reached.
> 
> Update the driver to match the documentation (and Windows driver for the
> 1.62Gbps PLL settings), to get past the link training on lower
> resolution monitors.
> 
> Changes in v2:
> - Write swing settings (DRV_LVL) to the correct register
> - Configure TX LANE_OFFSET
> - Fail when asked to perform after-PLL with a single lane, since
>    expected values aren't clear.
> - Correct confusion between LDO_CONFIG and LDO_CFG, make sure LDO_CONFIG
>    values rate-specific
> - Drop 0x20 bit from LDO_CFG
> - Initialize correct DRV_LVL registers
> - Fix bogus AUXLESS_CFG1 write
> - Link to v1: https://lore.kernel.org/all/20260622-glymur-edp-phy-v1-0-814b45089ac9@oss.qualcomm.com/
> 
> Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
> ---
Tested-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com> #
Surface Laptop 8 (Mahua), eDP HBR2 4 lanes

Thanks,
Gopikrishna

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
