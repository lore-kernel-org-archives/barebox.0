Delivery-date: Fri, 18 Dec 2026 15:39:34 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeZ7O-003Gcd-1J
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 15:39:34 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id D826C205CD7
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 15:39:29 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="fSUP/7VO";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sqomwTvg;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604770; a=rsa-sha256;
	cv=none;
	b=RgqgFG1gC5xrOgoO+NDa4H8DPORescsQsnt7a8WvM86/j76bcw+ym3GvSOMperAaoJl6ea
	roahMCk+aqq2lCq3p/AvCAgFi9+cjQ0ycge5q8yPvDJwwsXxC9+kMdqnI0mF5/3PaYdro/
	nduHj85ew1iQdQuOB8lb8WRyRsLoO7zuAy8vv06Fez6NxOguQcaaC1KSVlM5aUqR8mtfbL
	Z3diZ9kmcPTHMxxBuLAunhfXp6N6Fr3sNRaQ8TsgK4iCMRvTKOpA+ljbYRpbX5CCgVWmO8
	9iQkYFKhzD6UbsMVroK5b/Jt5DH2W0EgA/2snwq7G1F9k66f33cuPTCN8WwN2g==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b="fSUP/7VO";
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sqomwTvg;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604770;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=GedQ7PARErzOQvb4eLOtudXxT2URFeBqNGsj4MBd5Ss=;
	b=VKtvu68fOXxvE+liS2aueQIEJr2FPQfp8Ohu5O/lcemsFdc+kVwhQNoGDQHsMc0Kvay2Xp
	ArzeWmBQlEkKtuVTIOVHLJu+malh2MvskuhA72A2clMZTht+z/AdpsdUmxUqocE/ocS8Gi
	yVpHy1OHJAr2ixkAPnuRnUjXg8IPp6TEAimOnx+Ni+Ix2hJEJpCRink3E+3kNrFH7llBIJ
	S6h2DB9lxs2zWYhe7h4iPRj9SOIEhLVbvTfmSkSTFdoR89yWSe0GR/dRsPu6TYhDHU9d9m
	VYeqOcgbHtY+VeNKh8jd+/kJ55FhxX0j9AB6+ZmTs/h6ENQ5ainlV/xabJ2SUw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GedQ7PARErzOQvb4eLOtudXxT2URFeBqNGsj4MBd5Ss=; b=fSUP/7VOMy3+w0
	EgBpFIJRqfBcOHN96AQFr7k8P+Cy5ce1STxMx6DcZHLC98ZwIj/pvp64bSM1Z0KJddCy4f8n8muUZ
	xkmIZx/r0Sj21EdGopmI/KKuOIk0Ew3p9sr1NhlhvW/IlSVOc5EqgzX3T2+GkxT6wDzaz+CakkEe5
	/9/+6wzexFtCd/czHX8pnPdT5DauNmNY0LigZDjRJiU86CxxHB32agZAbetE9uwUY17WQNfOEUnka
	3ErIX2Jn6DLyB8gofu8OcRHSLLfRdoPV6gUbKz3VaZShtmahF+ZyHO8G4bBVEqMYGsfGkyf2GsNOK
	yz9EU8CLkQq6k2ctWOyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6S-00000002nBY-3yyw;
	Fri, 18 Dec 2026 14:38:36 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZ6R-00000002n8P-0p0M
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 14:38:36 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1544370f8f.1
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 06:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604713; x=1798209513; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GedQ7PARErzOQvb4eLOtudXxT2URFeBqNGsj4MBd5Ss=;
        b=sqomwTvgA5IEH9SNywz4bkBqkkMAGYo0PAgqxCbxv7dblaBy++pYLCGMmY7V0m8ZyP
         5pNsdQKek9tepa/QCypWq6/sZoyc/kTgCGhQjfERtcEzsKQHjjzAZK4fzREsSfSQNoVG
         Yw6l78jnc8T44p49IAR4XYmlyPedTqkfobD1RRNnCg+u5rv0sorxiPEry/St/iERVapa
         tHhhAv8A+KDHxV/1kRkJBcr6cTVep7u4ZD345hvsLBqDRdjoRXi0FgjNOtWHt0MODdc1
         NimlRWyTYY4gzoJqh3xCPgKoEvegqFmXGlJe/cM5Lx698/SeNVFjZcKS78yu1RidIBFR
         FtRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604713; x=1798209513;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GedQ7PARErzOQvb4eLOtudXxT2URFeBqNGsj4MBd5Ss=;
        b=FUp7YI+bPrv0xy5h0UYZ40ZbBCYAENPdOV7y2AUyqXalFVhYz0YwnBDhrwEusc9kxE
         47FXZo1JOPiPaI1hZ+rU/eRFJtuELWCjRvvp3aWi5Ov0JL8rRCGHEzdaYvm5t1hkX8wd
         n71PJUJV8/ICqTXgZlTbvL+H5GgHXgbzxbGev7KrZCPU3mX1diF5VHXPFiwtWdosKFQn
         dtLPZmEwVlIG9+OinjhZdAAi6CBHyQM4PP9GX1a50ZJLnIkdMJcLDMqtJr+u7rMp9dsl
         dqJu4zwv2fph1U0a7Ogl+u/ypl065fYlv0PYdLaoc28ZgvN3DDNp+IIyz5BYfA5xklXi
         FASQ==
X-Gm-Message-State: AB4q+uHVqLjVg3O5rbAYFdAH28SWt+Q16tfee1U4hSVPg4wCxoTVxkfz
	Qwr8J/jpvWhg1BoU5lG/6WkC6TWmal4yPKOFF/Llqew4Xm0G+r0MwPbUkvw7CG4U
X-Gm-Gg: AZFdTZeUZcjSh9nUuSGgmciORIyz5z4dsUkZV8Bp/okbA2ieI3nkCVOArsWfjxNXR0m
	/Imqa3MX1x6JoRn+he7bGMZBr5yQNyZjYCZ6ZGVkWwtHBwDgh/7IPGorthgVvIijsTBQhPqAmYS
	JO1PKw+UARvJ/IZkSEOab5f2z7xz83s1kMmX0mTq8IZCDl/YSfrTXLMoBHFAhCzfuSVp/ASB6SV
	rjqrUt3XaRwqHe/7jo4n9fqOKsh8MZOfdVB1p0kH+taynvjP3jbs8WNAguN1pDa5aZFHTkxFaeM
	49MPKgggNdsYEQQEcEZoPhxqyIkCbEgW7SR/78S/k5hARHOb5xivgXr1Y4/Ywkp+M/pxQdMsUqp
	Fxhv5w6Tw5ev6WiCucK1RI7uBjo7dprQHJaVDGaKuQVEfP36JNIAryWUClgZavCBfR6x6ABbnEX
	4m24c+NKAIrlpji1tqyH3WeAs8w+e+89oGDTo3ZMvympXxxSdx+r3ulHORPV5b7C6PihiCQW7Lf
	7jXRzXUbMJf+/3pwZVWf14y38wRQatvI03+ThwYJLrxvLL2CdZ8j0yPuj6aO4QPbOLJsJ2VG8tO
	Ldy08TCBwbo/7LDQfMu3sK0pDREnHr8HKvQVYfdfjmS/0Gnroue8wavbVukeV+f+xnbDPKE0LDY
	r
X-Received: by 2002:a05:6000:25c5:b0:4a7:a8f:527a with SMTP id ffacd0b85a97d-4ed6e066ef9mr4332621f8f.7.1797604712959;
        Fri, 18 Dec 2026 06:38:32 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm9629474f8f.6.2026.12.18.06.38.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:38:32 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 04/13] MIPS: provide dma_alloc_writecombine()
Date: Fri, 18 Dec 2026 17:38:11 +0300
Message-ID: <20261218143820.2840195-5-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
References: <20261218143820.2840195-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_063835_281824_94737A9E 
X-CRM114-Status: UNSURE (   8.06  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  MIPS is cache coherent and only provides dma_alloc_coherent().
    Video drivers such as rockchip_drm_vop2.c call dma_alloc_writecombine() unconditionally.
    That works on ARM and sandbox because their <asm [...] 
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  3.3 RCVD_IN_SBL_CSS        RBL: Received via a relay in Spamhaus SBL-CSS
                             [185.119.3.191 listed in zen.spamhaus.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:42c listed in]
                             [list.dnswl.org]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: D826C205CD7
X-Spamd-Result: default: False [-8.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	RECEIVED_SPAMHAUS_XBL(1.00)[185.119.3.191:received];
	RECEIVED_SPAMHAUS_CSS(1.00)[185.119.3.191:received];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	BAD_REP_POLICIES(0.10)[];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.191:received];
	RCVD_COUNT_THREE(0.00)[4];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	TAGGED_RCPT(0.00)[];
	R_SPF_ALLOW(0.00)[+mx:c];
	FORGED_SENDER_MAILLIST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::42c:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 5hc5wkwwu8quwh93g5gmeamjez8w3rrt

MIPS is cache coherent and only provides dma_alloc_coherent(). Video
drivers such as rockchip_drm_vop2.c call dma_alloc_writecombine()
unconditionally. That works on ARM and sandbox because their
<asm/dma.h> aliases it to dma_alloc_coherent(), but on MIPS the symbol
is undefined and only shows up at link time:

  ld: drivers/video/rockchip/rockchip_drm_vop2.o: in function
      `vop2_register_plane':
  rockchip_drm_vop2.c:(.text.vop2_register_plane+0x200): undefined
      reference to `dma_alloc_writecombine'

Add the same one-line alias ARM and sandbox already use. Reachable with
ARCH=mips randconfig and CONFIG_DRIVER_VIDEO_ROCKCHIP_VOP2=y.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/mips/include/asm/dma.h | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/mips/include/asm/dma.h b/arch/mips/include/asm/dma.h
index c1cf0e50af..508e29ffe7 100644
--- a/arch/mips/include/asm/dma.h
+++ b/arch/mips/include/asm/dma.h
@@ -46,6 +46,13 @@ static inline void *dma_alloc_coherent(struct device *dev,
 	return (void *)CKSEG1ADDR(virt);
 }
 
+#define dma_alloc_writecombine dma_alloc_writecombine
+static inline void *dma_alloc_writecombine(struct device *dev,
+					   size_t size, dma_addr_t *dma_handle)
+{
+	return dma_alloc_coherent(dev, size, dma_handle);
+}
+
 #define dma_free_coherent dma_free_coherent
 static inline void dma_free_coherent(struct device *dev,
 				     void *vaddr, dma_addr_t dma_handle,
-- 
2.56.1



