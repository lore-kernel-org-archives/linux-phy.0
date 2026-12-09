Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F02606A31D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 10:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r3QmHf/5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfzgQPK4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sQ33OA/h5oi/fsmPs8FIS//GMjA+W83TkiRET1EhB4c=; b=r3QmHf/5LzX+9mg0HmrWWYY3MV
	GmnRX5+h8DVzjSLdwWvcl8pjgu2tV4d/7BuTYoYNSBzgNKUGTCbF8WHxIXcf+MuuXL7EqTjjcSi8Y
	9qkHbuiWVNBhLcsPGgyMsT17KrJ7dFYn18WyhKHJvqkSgKmc5Zvvn8jmVVWKs69ze9UcYcWpcr5+a
	I897RBwxw4ecj/Llf4tKuVgn6NdAUp4iOZTWH2XsfEQ2Kep77O1l+qygAA+CpobZqiDBZ90EU4xKq
	S2+h2J1uFGmzigJ/3TQ7HDJlP8kqap3P6LqVwWnLpo1a7uKBzzbA3u7ZYpt/7xq9scoN4nZDsmwHm
	j3ywGThA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEfP-0000000BWTW-2ZzM;
	Wed, 09 Dec 2026 10:12:55 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEeu-0000000BWQH-3lac
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 10:12:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E97DF6123B;
	Wed,  9 Dec 2026 10:12:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FAA71F0092B;
	Wed,  9 Dec 2026 10:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811143;
	bh=6Vy3oON5q/8gaa14712h+iirruF0s73bd0Jcjvrh6Q8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nfzgQPK4SMWj0GX2maopDY1/BVFrZWTKk+5KsYuiD/cGvu1K9yBA4Cf9RLsYELk90
	 FH3Z6rJl85aorYh1cJVDxfMXJ4N0mQ2I8FpywoSVBG2oUvHjdkyl4MjWn9HKZ2hLN/
	 2r/FdEq5mbWzQribCyGkGR4KndyfJdtqdQtB6JPkluBhuKeD/1yGkYKr7Cv8x2QkHz
	 tnkndizDo5g9jwHdubXkqmdQQ8iJUTyLGpFXa/yPSiAlU/Z2gLYTlrFkwz2J5Xjiaq
	 9efoMibnMN4UL9L0M3KGVDNV0e3wpHYE9orPZ5fntrvwNzdAdA8PA/6gSGOR0MlRRr
	 Yf11nkvq8X/+w==
Message-ID: <sashiko-outbox-258479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 05/11] phy: qualcomm: qmp-combo: Add
 hardware-specific dp_aux_cfg2 and dp_phy_cfg1 fields
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261209-glymur-phy-v3-v7-5-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
 <20261209-glymur-phy-v3-v7-5-f4fbde8755a0@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 10:12:23 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBxY29tLXFtcC1jb21i
bzogY29tbWl0IG1lc3NhZ2Ugb21pdHMgbm9yZCBhbmQgbWlzc3RhdGVzCiAgdXBkYXRlZCBEUCBj
ZmdzCi0tCgpjb21taXQgNGZiYWFlYWI1MjIwZmE2NGI2OTI4YjNkYTFkYThkM2NkMDhkOTU5YQpB
dXRob3I6IFJpdGVzaCBLdW1hciA8cml0ZXNoLmt1bWFyQG9zcy5xdWFsY29tbS5jb20+CgpwaHk6
IHF1YWxjb21tOiBxbXAtY29tYm86IEFkZCBoYXJkd2FyZS1zcGVjaWZpYyBkcF9hdXhfY2ZnMiBh
bmQgZHBfcGh5X2NmZzEgZmllbGRzCgpUaGlzIGNvbW1pdCBhZGRzIGRwX2F1eF9jZmcyIGFuZCBk
cF9waHlfY2ZnMSBmaWVsZHMgdG8gc3RydWN0IHFtcF9waHlfY2ZnCmFsb25nIHdpdGggVjQ1NiBh
bmQgVjggcmVnaXN0ZXIgdmFsdWUgY29uc3RhbnRzLCBhbmQgcG9wdWxhdGVzIHRoZW0gaW4KcGxh
dGZvcm0gY29uZmlndXJhdGlvbiBzdHJ1Y3R1cmVzLgoKPiBQb3B1bGF0ZSB0aGUgbmV3IGZpZWxk
cyBpbiBhbGwgZXhpc3RpbmcgRFAgUEhZIGNmZyBzdHJ1Y3R1cmVzOgo+IC0gVjQ1Ni1iYXNlZCBw
bGF0Zm9ybXMgKHNhcjIxMzBwLCBzYzgxODB4LCBzYzgyODB4cCwgeDFlODAxMDAsIHNtODI1MCwK
PiAgIHNtODM1MCwgc204NDc1LCBzbTg1NTAsIHNtODY1MCwgc204NzUwKSB1c2UgVjQ1NiBjb25z
dGFudHMKPiAtIEdseW11ciAoVjgpIHVzZXMgVjggY29uc3RhbnRzCgpbU2V2ZXJpdHk6IExvd10K
RG9lcyB0aGlzIGRlc2NyaXB0aW9uIG1hdGNoIHRoZSBkaWZmPyAgbm9yZF91c2IzZHBwaHlfY2Zn
IGlzIGFsc28gcG9wdWxhdGVkCndpdGggdGhlIFY0NTYgY29uc3RhbnRzLCBzbyBub3JkIGlzIG1p
c3NpbmcgZnJvbSB0aGUgbGlzdCBvZiBWNDU2LWJhc2VkCnBsYXRmb3Jtcy4KCkluIGFkZGl0aW9u
LCB0aGUgdGhyZWUgUU1QIHYzIERQIFBIWSBjZmcgc3RydWN0dXJlcyAoc2M3MTgwX3VzYjNkcHBo
eV9jZmcsCnNkbTg0NV91c2IzZHBwaHlfY2ZnLCBhbmQgc202MzUwX3VzYjNkcHBoeV9jZmcpIGFy
ZSBsZWZ0IHVucG9wdWxhdGVkLCByYXRoZXIKdGhhbiB1cGRhdGluZyBhbGwgZXhpc3RpbmcgRFAg
UEhZIGNmZyBzdHJ1Y3R1cmVzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2Fz
aGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwOS1nbHltdXItcGh5LXYzLXY3LTAtZjRmYmRlODc1
NWEwQG9zcy5xdWFsY29tbS5jb20/cGFydD01CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdAps
aW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
