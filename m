Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16864606A322
	for <linux-phy@archiver.kernel.org>; Thu,  3 Dec 2026 08:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h3JGJ84S;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZXkZ7qH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NYRgVpir
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X0LAefzIyKiAx489O8Yf8l8TbhX2ktL8xpWbdlZDwDk=; b=h3JGJ84S7SwZAp+U7UAnMpRVHI
	pums9jnQq0HX4P8teUF56DCvKdPM8SM+5k9i/3diQhqn4Hp6/2NCXQbV3B0VPTxkLWU8ImIWdOBj9
	A4CjinQ8mZ63wbnW1oHmmMaQqCZpO3nUlg8OIAaaCnUf6puj6MVnj+8SD9FdtM+ZAqRhZ0cojG9Lx
	UELcOE/uv9ShYR6j/GZHeeJtRmsCAvTFKtMRUS67WNNtPVAsaiYHJ4b4LySBn/mnjmHsDopxWLNIo
	EXOxjoS+3EZOe6pgZbZ2YF08wpR8SumACAS+FTYbgHJc4U1ucyi8MVga7c1cmYJQ0zbC5csfdin/b
	QfXDgwhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ243-0000000DpOy-3Leu;
	Thu, 03 Dec 2026 08:21:15 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ240-0000000DpOP-1QsG
	for linux-phy@lists.infradead.org;
	Thu, 03 Dec 2026 08:21:13 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jxlN4058587
	for <linux-phy@lists.infradead.org>; Thu, 3 Dec 2026 08:21:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=5ZKA2pg+sIz0iwa3NcZ3jB3H
	Kqfsd6edNUZgm5gcEm0=; b=pZXkZ7qHaL73jw8p6sc4IYgiHkfCpL8kS2ZI42vI
	BTrPiglN4J7EF18a0sNMxKPbqFOXIxsiszNrcjp/ByihPS6XNqyxE/RvV1kqkUUa
	sa3f7l0TfdRjeErVYnJsBaOm/bHungoWeC3P72QK2tCLKv3pa2x0KTkbZkgntpP+
	9uX8lPC4bCCCFH5IdIif1/VJaKNOOurpH7YekdUvnRXpxyGe9dE3IzRDjo3Jbkzv
	4t3M93348rmdnRm5KBJxkTkhX+DVTZhVPhqsgxkekYEqJ7JECO633/YIvqzji8pA
	9NpkR4vNikuCoG5LZRYlAwY94vHCQ914eV3qMCddP/xi9g==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqgj7j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 03 Dec 2026 08:21:11 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5b37993ecso10801894c88.0
        for <linux-phy@lists.infradead.org>; Thu, 03 Dec 2026 00:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796286071; x=1796890871; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZKA2pg+sIz0iwa3NcZ3jB3HKqfsd6edNUZgm5gcEm0=;
        b=NYRgVpirZxb00iURIZoNbqIBsM6EjyDbIU7xDqHPRnd5jloiQiv3eV1Q6WAymNakT9
         9y8ZJU7xFCzfU8bFDpUyiRfyEqmsH/+2gatgkx3wooE1vnmggtFSjAiYzrBudkZZ5kRJ
         4kaWkz5PFj4H19Bu7xUT7ekK697T3aZEu6H0wmhwnDXkZZCnQESsgUSRXuZofaw5NaiI
         nhOf5+W++vvzcDJH+sSCvU59h0tor9a8CORO7suJPtmglXLkuKgOHdI9IfFLvSHU8nVb
         HdicXU3NJ6EGxoXVELUGd2YdlhntCd3FB2I7OYjLh24WO2S0usCg+V67If7IgQ4sPwrm
         U++Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286071; x=1796890871;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZKA2pg+sIz0iwa3NcZ3jB3HKqfsd6edNUZgm5gcEm0=;
        b=2fiCm20o0vxZ/15qhLUg67t8aYhnxOXSEuIBiUlLGbR5IrdzYwtthmkkT3xFSSglYc
         nw+Cmetj+Be/b73NjRmhKW2ludUQqSN2yqPfoLTv8+18Vdp4jhDoxSpLegcKl/GFKQJh
         a24HWHRsHEji//ZL6aZheYLhXmfdhL/sVYdMpkdrEFh6fhIwncdCZWhNLDLHr2f3Z8vq
         IXXbPtQLnFyT9e/mwyBwLMw+Fx/VW1ZOvAxFQEvLuxaG1O1LrH9rM1t47gO2zwCub0KN
         hDic3hnSPxjklMD5gntZd+btgd3+tbQEo48RcXPoaqFxBwfmDm2ipJtYvljrNkL3Xyib
         eaAQ==
X-Forwarded-Encrypted: i=1; AL+hErHzTU/RqC9864B2xTofNyyZawipAAG70XLZTJ5snDG9DY9BULraYdh8nFXHZtpavPDu+McpEEIfmS0=@lists.infradead.org
X-Gm-Message-State: APuU4Z9DmewOQ/V6zbh+XF5KfEc8AqgCDCBHqnu7HFtW8+6OeY/XHdXW
	+LoAE2Mr2ql9oDswtBq8hnjhLjKl4jip/UPgWBBegWDlYVCeBVs6HuWvrJr1MNfLRlSZiu1ztzC
	yPUOBsuDVHPQmynJoa3fQjy9eRfDKfMfWoZxGiqXxRg6sBp57Hw/n+oaDVGQsLsAb7lfz
X-Gm-Gg: AZFdTZdEKje/hy5/JZwJewh6kleRdOaBZcsIGn+cov5MII3JYFTxgDQodVqXteVL32J
	UWE18oYVUy6mCFDtdu1llyUnqJc+jpNaKvDwDpfH9dXaMJytfbd4Lx0QGXJSd4p3S+Kgzm6R3bw
	L0Vu5JmwQZ7siAQEORf6ZFX+fQLHTxOCym96NgJOUR4MUPspjs8pGIhy9md8X4vfCbVnAfUdFUK
	+pFmTA4U2z2fH/C9TuijWN2H0J/Tt/1nLzlMEuKP3DyxgsRB4ze0S/womCuiy/dtle+wMOD6mcS
	llYi5n8ZV9QacXpFasQ9vGaLaHsjChkhR9fVuxu2jBLShfmgAEIVF2Q8tOUvcjETKFTTTkuOyxW
	YhKLXSG+tR1OfqT1ibHb5rcHaPhVbU9Oaj+PN64J6Ea6wXtmF7f2YZVQe4ISbvZiZH/1FBzA4zV
	r2f0zXWj4Mp10brzGFfCbvBA==
X-Received: by 2002:a05:701b:240b:b0:1b5:c1c7:6a4a with SMTP id a92af1059eb24-1b5c1c76b44mr5889487c88.25.1796286070640;
        Thu, 03 Dec 2026 00:21:10 -0800 (PST)
X-Received: by 2002:a05:701b:240b:b0:1b5:c1c7:6a4a with SMTP id a92af1059eb24-1b5c1c76b44mr5889453c88.25.1796286070070;
        Thu, 03 Dec 2026 00:21:10 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm157759766c88.14.2026.12.03.00.21.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:21:09 -0800 (PST)
Date: Thu, 3 Dec 2026 00:21:07 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Joonhoe Kim <26rote@gmail.com>
Cc: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, andersson@kernel.org,
        konradybcio@kernel.org, heikki.krogerus@linux.intel.com,
        abel.vesa@oss.qualcomm.com, abelvesa@kernel.org,
        wesley.cheng@oss.qualcomm.com, krishna.kurapati@oss.qualcomm.com,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com,
        neil.armstrong@linaro.org, val@packett.cool,
        balaji.kalkonda@oss.qualcomm.com, tvlad744@gmail.com,
        effeffe99@gmail.com, prashanth.k@oss.qualcomm.com,
        yongxing.mou@oss.qualcomm.com, tapas.rana@oss.qualcomm.com,
        vkoul@kernel.org, linux-phy@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        jack.pham@oss.qualcomm.com
Subject: Re: [PATCH v4 0/2] usb: dwc3: qcom: Keep USB 2.0 working in
 DisplayPort-only modes
Message-ID: <axEmc_IxQd70AERZ@hu-petche-lv.qualcomm.com>
References: <20261119124558.1548-1-26rote@gmail.com>
 <awT6qwRVeAuPRBth@hu-petche-lv.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <awT6qwRVeAuPRBth@hu-petche-lv.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMyBTYWx0ZWRfX3askGexh1DyO
 QcYIX56sHjR8s7LQoNNLDVGQ/8rcCNLbdyVRjF/rawj9dgS4ag7yrrDL6czdw6gEBoSpCaiQQED
 SgiYb/FFd5xZp6Jq+7kwWp19tHvsvp3t0IEtlStP5Fpfqrqncy+0p+JMO3L6mVLdRNgMw8HCWAU
 GFWHKZfdSveikJ/XC432JSLBSV8pVRPApb72CUf851OxpjlgwEEtw+r0DvH2kSVruX/6fWePe5E
 nUeN3rVeqRQdwtdPn8ZsAIwUN8xXxUml1QYAfBjoByPSSc6RmlMG/OKtXT2r3NXi+q5Fec7mn3+
 RJML5C7nK3kh+6V5RXdTuOvVsJNZzC4IGQw/gonAMJEeWkp6/SyQFyJbMhayuFyRUpimYvwvZrM
 EeBVLI7SPgyQLed2SPxXaI8+zU/0sPENbGxU6aUytcnZ+QPQHNXyy/GRPF6hWqemwDfa7qk8e1u
 ncHp0R3NkrBVIVOOYog==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMyBTYWx0ZWRfX1tzEtRUIsl3+
 7lZbMLPEdLO5wSkBPaeobC0CYeuuFazi94pmyqiW5TF9eDEJzmP787RsocccLgasJWD7f96J6wp
 QJWepDboettheXN/ig5cS7DIrzJRkPo=
X-Proofpoint-GUID: mYL03DNpkirf6MjYHXUqMNvgunWsY0Yf
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b112677 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=QX4gbG5DAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=jp54ifPz931SL2GrCewA:9 a=CjuIK1q_8ugA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-ORIG-GUID: mYL03DNpkirf6MjYHXUqMNvgunWsY0Yf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_002112_392726_41D8FE58 
X-CRM114-Status: GOOD (  41.31  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-11-23 18:47:07, Peter Chen wrote:
> 
> Thanks for explaining the trade-off in the cover letter, I may
> still prefer that the PHY notifies the controller is better, for
> the reasons below.
> 
> - The controller may not know well what the PHY really did or is going
> to do:
> 
>    qmp_combo_typec_mux_set() has its own policy. It does not
>    reconfigure while DP is powered on, and it skips the switch when
>    the PHY is not initialized
>    (drivers/phy/qualcomm/phy-qcom-qmp-combo.c):
> 
> 	if (qmp->qmpphy_mode != QMPPHY_MODE_USB3_ONLY && qmp->dp_powered_on) {
> 		dev_dbg(qmp->dev, "typec_mux_set: DP PHY is still in use, delaying switch\n");
> 		return 0;
> 	}
> 
> 	/* The mux still receives Type-C events, even if all PHYs are uninitialized */
> 	if (!qmp->init_count)
> 		return 0;
> 
> At above cases, no switch clock from PIPE to UMTI is needed.
> If qmp-combo calls the controller right before it tears the PHY down
> and again after it brings it up with the new mode, the controller does
> not add wrong or useless settings. It uses the UTMI clock while the
> PHY is being reconfigured, and goes back to the PIPE clock only if the
> new mode has USB3.
> 
> - Once DT ABI is added, it combines the kernel code with DTS. It needs
> to maintain both DT property (graph) and kernel code correctly, eg,
> it also depends on the layout at pmic-glink node. If using PHY notifies
> controller solution, it adapts for all related SoCs, and no dts
> dependencies. 
> 

Hi Joonhoe,

We may want this feature to move on since it is important for USB/DP altmode
application. The similar solution at Rockship seems to settle down [1], there
is no more comments from both USB and PHY maintainer, would you accept
the notify solution from PHY to Controller? If you accept, do you want to
implement by yourself or could accept that we (qcom) implement it? Thanks.

[1] https://lore.kernel.org/all/20261114-b4-rockchip-dwc3-rockchip-glue-v19-0-b79fb5f4b42a@collabora.com/

Peter

> Thinh, What's your opinion?
> 
> Peter
> 
> > 
> > On Kaanapali the PHY becomes a mode switch with Balaji Kalkonda's
> > DisplayPort series [2]. The controller side for that SoC is a DTS patch
> > sent separately to the Qualcomm tree [3], and Tapas Rana has sent the
> > same for Glymur [4]. Neither should be applied before patch 2: once the
> > controller node has "mode-switch", pmic_glink_altmode defers its probe
> > until dwc3-qcom registers the mux, which only patch 2 does.
> > 
> > Patch 2 is on top of Filippo Falezza's "usb: dwc3: qcom: Restore UTMI
> > PIPE clock on resume" [5] and reads the selected clock back from
> > QSCRATCH, which loses its contents in system suspend on SM7250. [5] is
> > still under review; patch 2 will be rebased if it changes.
> > 
> > Patch 2 adds "depends on TYPEC || TYPEC=n" to USB_DWC3_QCOM, so with the
> > arm64 defconfig (TYPEC=m) dwc3-qcom is built as a module.
> > pmic_glink_altmode then probes later, and a monitor attached at boot
> > depends on Yongxing Mou's "drm/bridge: aux-hpd-bridge: replay last HPD
> > status on hpd_enable" [6] to be detected.
> > 
> > Tested on a Lenovo Y700 Gen 5 (TB323FU, Kaanapali) with the series
> > backported to a v7.3-based tree that also has [2], [3] and [5], with a
> > USB-C monitor that has an MST hub (two displays, DisplayPort over four
> > lanes) and a USB 2.0 hub. On each of 5 plugs the controller switched to
> > the UTMI clock 1-2 ms before the PHY switched, back to the PIPE clock on
> > the next USB state, and the monitor's hub enumerated. After each of
> > three s2idle cycles with the monitor attached, both displays and the hub
> > came back. Plugging the monitor in during s2idle woke the tablet. The
> > mode arrived after the glue had resumed and was applied right away,
> > before the PHY switched (once with each clock selected beforehand); the
> > path that applies a recorded state on resume was not hit. A USB-C hub
> > with DisplayPort and USB 3 kept the PIPE clock, and a USB 3 stick on it
> > ran at SuperSpeed.
> > 
> > Changes in v4:
> > - Patch 1: add Reviewed-by from Krzysztof
> > - Patch 2: mutex_lock()/mutex_unlock() where nothing returns early
> >   (Krzysztof)
> > - Patch 2: leave the probe code as it was apart from the new argument
> >   (Krzysztof)
> > - Rebase on next-20261118
> > - Link to v3: https://lore.kernel.org/all/20261112113838.506-1-26rote@gmail.com/
> > 
> > [1] https://lore.kernel.org/all/avZ7-Ax-_VwcJhYG@hu-petche-lv.qualcomm.com/
> > [2] https://lore.kernel.org/all/20261022-kaanapali_dp-v3-0-b5ae8e6083c3@oss.qualcomm.com/
> > [3] https://lore.kernel.org/all/20261112113921.1143-1-26rote@gmail.com/
> > [4] https://lore.kernel.org/all/20261117113834.925310-1-tapas.rana@oss.qualcomm.com/
> > [5] https://lore.kernel.org/all/20261027-dwc3-utmi-resume-v1-1-ca9f0aa65783@gmail.com/
> > [6] https://lore.kernel.org/all/20260803-drm-usbdp-preboot-v1-1-2539b362be00@oss.qualcomm.com/
> > 
> > Joonhoe Kim (2):
> >   dt-bindings: usb: qcom,snps-dwc3: Add mode-switch
> >   usb: dwc3: qcom: Use the UTMI clock as PIPE clock in DisplayPort-only
> >     modes
> > 
> >  .../bindings/usb/qcom,snps-dwc3.yaml          |   5 +
> >  drivers/usb/dwc3/Kconfig                      |   1 +
> >  drivers/usb/dwc3/dwc3-qcom.c                  | 150 ++++++++++++++++--
> >  3 files changed, 143 insertions(+), 13 deletions(-)
> > 
> > 
> > base-commit: e8017d29067fd1310a65c3494ce1a1b492adbac6
> > prerequisite-patch-id: a793fca7329dac964c21459f8d7a8b003d36d84d
> > -- 
> > 2.53.0
> > 
> 
> -- 
> 
> Thanks,
> Peter Chen

-- 

Thanks,
Peter Chen

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
